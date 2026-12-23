local Walk = require("tests.story_walk")
local walk = Walk.new("books.bell-grew-leaves.bell-grew-leaves")
walk:play({
  { "examine roof leaves", expect = "high above the court" },
  { "take leaves", expect = "out of reach" },
  { "ring root bell", expect = "Tuk" },
  "east",
  { "read signal tile", expect = "three white leaves" },
  { "pick up the reed wick", expect = "stem is hollow" },
  "west", "north",
  { "turn on the tap", expect = "fills faster" },
  { "turn on the tap", expect = "already running" },
  "examine soaking bowl",
  { "put reed wick in soaking bowl", expect = "goes dark" },
  "east",
  { "open frost shutter", expect = "lift the peg" },
  "west", "south",
  "examine root bell",
  { "put reed wick in root bell", expect = "takes hold" },
  { "ring root bell", expect = "THE END -- THREE LEAVES FOR YES" },
})
assert(walk.finishes == 1 and not walk:running())
print("ok - bell-grew-leaves typed walkthrough: " .. walk.steps .. " steps")
