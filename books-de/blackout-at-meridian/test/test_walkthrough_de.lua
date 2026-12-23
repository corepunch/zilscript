local Walk = require("tests.story_walk")
local module = "books-de.blackout-at-meridian.blackout-at-meridian"
local walk = Walk.new(module, 97)
local env = walk.env

local function play(commands)
	for _, command in ipairs(commands) do
		local output = walk:command(command)
		assert(not output:find("Ich kenne dieses Wort nicht", 1, true), command .. ": " .. output)
	end
end

play({
	"nimm gurt", "binde gurt an schienen", "rette passagiere", "osten",
	"untersuche konsole", "drehe lampe", "ziehe hebel", "westen", "unten",
	"untersuche tafel", "osten", "westen", "oben", "osten",
	"süden", "norden",
})
play({
	"westen", "westen", "süden", "norden", "lies gezeitentafel",
	"osten", "ziehe riegel", "nimm haken", "westen", "süden", "oben",
	"stecke haken in leine", "rette decksfrau", "westen", "ziehe klinik",
	"süden", "lies kaiverzeichnis", "osten",
})
assert(env.MD_FERRY and env.MD_CREW == 1 and env.HERE == env.MD_TRIAGE,
	"the German river rescue and dispatch route should reach Triage")

play({
	"norden", "benutze gegensprechanlage", "norden", "schiebe wagen",
	"rette patienten", "nimm verbindung", "süden", "sprich in die Gegensprechanlage",
	"süden",
})
assert(env.MD_CLINIC_REPORT and env.HERE == env.MD_TRIAGE,
	"the German clinic route should report back to Triage")

play({
	"westen", "lies lastentafel", "schiebe bank", "rette haendler", "norden",
	"nimm zelle", "ziehe dachbake", "süden", "osten",
})
assert(env.MD_MARKET_REPORT and env.HERE == env.MD_TRIAGE,
	("the German market route should report back to Triage (market=%s report=%s room=%s): %s")
		:format(tostring(env.MD_MARKET), tostring(env.MD_MARKET_REPORT), tostring(env.HERE), walk.output))

play({
	"oben", "lies schaltbuch", "norden", "stecke verbindung in halter", "norden",
	"stecke zelle in buchse", "norden", "untersuche horn", "norden",
	"drehe trommel", "osten", "ziehe riegel", "osten", "benutze hörer",
})
assert(env.MD_LATCH and env.MD_TRANSFER and env.MD_LINK and env.MD_BUFFER,
	"the German command route should complete each Heights device")
play({"unten"})
assert(env.MD_CLEAR and env.HERE == env.RELAY,
	"the German feeder handset command should confirm clearance: " .. walk.output)
play({"deaktiviere konsole"})

assert(walk.finishes == 1 and not walk:running(), walk.output)
assert(env.MD_CLINIC_REPORT and env.MD_MARKET_REPORT and env.MD_CLEAR)
print("ok - deutscher Meridian-Walkthrough erreicht das Ende über beide Bezirke")
