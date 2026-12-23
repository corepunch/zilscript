local Walk = require("tests.story_walk")
local walk = Walk.new("books.borrowed-tomorrows.borrowed-tomorrows")
walk:play({
  { "examine cabinet handle", expect = "no keyhole" },
  { "take handle", expect = "screwed to the door" },
  { "pull cabinet handle", expect = "lies a tomorrow leaf" },
  { "search lending cabinet", expect = "lies on the shelf" },
  { "take tomorrow leaf", expect = "records your name" },
  { "search lending cabinet", expect = "page-shaped patch" },
  "north",
  { "read loan receipt", expect = "SUN THE VILLAGE CAN'T USE" },
  "south", "east",
  { "read folding board", expect = "OPEN THE OLD FOLDS" },
  { "spread out the tomorrow leaf", expect = "width of your arms" },
  "north",
  "examine reading frame",
  { "put tomorrow leaf in reading frame", expect = "Both clips hold" },
  { "read the tomorrow leaf aloud", expect = "answer comes from every side of the square" },
})
assert(walk.finishes == 1 and not walk:running())
print("ok - borrowed-tomorrows typed walkthrough: " .. walk.steps .. " steps")
