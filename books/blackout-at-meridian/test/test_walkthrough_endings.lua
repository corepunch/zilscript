-- Meridian endings: victory via lever (after strap + lamp) and city finish.
local Hero = require("books.blackout-at-meridian.test.hero")

local function ended(h, title)
	assert(h.output:find("THE END: " .. title, 1, true), "ending should be " .. title .. ":\n" .. h.output)
	assert(h.w.finishes == 1 and not h:running(), title .. " ends the story through FINISH")
end

do
	local h = Hero.new()
	h:start()
	h:send("take rescue strap")
	h:send("tie strap to rails")
	h:expect("rescue passengers", "pass the passengers down")
	assert(h:state().rescued, "strap secures the rescue")
	h:expect("east", "hovers by the console")
		h:expect("disable console", "stun beam fires")
	assert(not h:state().disabled, "console blocked without distraction")
	h:send("east")
	h:send("turn inspection lamp")
	h:expect("disable console", "console wakes")
	assert(h:state().disabled, "lamp distraction unlocks console")
	h:finishCity(1)
	ended(h, "THE LIGHTS OF MERIDIAN")

	h = Hero.new()
	h:start()
	h:send("take rescue strap")
	h:send("tie strap to rails")
	h:send("rescue tram")
	h:send("east")
	h:send("turn inspection lamp")
	h:expect("strike drone", "crashes to the floor")
	assert(h:state().disabled, "drone taken down with lamp distraction")
	h:expect("strike drone", "already out of action")
	h:expect("pull lever", "console wakes")
	h:finishCity(2)
	ended(h, "THE LIGHTS OF MERIDIAN")
end

print("ok - Meridian victories: lever via distraction, drone strike via distraction")
