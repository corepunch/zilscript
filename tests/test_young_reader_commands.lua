-- Natural commands observed during the Read with Kids first-reader pass.
-- Exercise the story runtime, not a second parser or a UI autocomplete shim.
local Walk = require("tests.story_walk")
local function book(id)
    return Walk.new("books." .. id .. "." .. id)
end

local bell = book("bell-grew-leaves"):play({
    { "check out bell", expect = "right size for a wick" },
    "east",
    { "check tile", expect = "three painted pictures" },
    { "pick up wick", expect = "cut to fit the round hole in the root bell" },
    "back", "north", "turn spout", "soak wick in bowl", "south",
    { "stick wick in hole", expect = "the root takes hold of it" },
    "north", "east", "open up shutter", "west", "south",
    { "ring bell", expect = "THE END -- THREE LEAVES FOR YES" },
})
assert(bell.finishes == 1)

local library = book("borrowed-tomorrows"):play({
    { "check out cabinet", expect = "cabinet" },
    "open up cabinet",
    { "check in cabinet", expect = "A tomorrow leaf" },
    { "grab page", expect = "the leaf records your name" },
    "east",
    { "lay page on table", expect = "little square opens out" },
    { "spread out page", expect = "already opened out" },
    "north", "fit page in frame",
    { "read from frame", expect = "THE END -- ROOM FOR EVERY NAME" },
})
assert(library.finishes == 1)

local weather = book("pocket-weather"):play({
    { "check out official forecast", expect = "continuous rain over the parade" },
    { "speak with mica about yesterday", expect = "archive south of the dispatch post" },
    { "chat to mica", expect = "Mica" },
    "grab card", "south", "search weatherbox", "pick up report", "north", "west",
    { "hold report over kettle", expect = "The fold uncurls" },
    { "read report", expect = "Ludo asked Nimbus to stop" },
    "grab spoon", "west", "look in apron", "take button", "take ribbon",
    "north", "give button to aster", "east", "down", "up", "turn vane",
    "down", "east",
    { "dig soil with spoon", expect = "dry gutter beside the seedlings" },
    { "clear gutter with spoon", expect = "No roots break" },
    "west", "north",
    { "tie ribbon around chime", expect = "CLANG becomes tok" },
    "east", "listen to nimbus", "show report to nimbus",
    "ask nimbus about pause", "ask nimbus about promise",
    { "write promise on card", expect = "PAUSE WHEN ANYONE ASKS" },
    "west", "south", "south", "show card to mica", "east",
    "stick card into slot", "west", "north",
    { "choose drizzle", expect = "THE END -- A FORECAST YOU CAN KEEP" },
})
assert(weather.finishes == 1)

local toys = book("wondertown")
assert(toys.output:find("Type EASY to start the optional countdown", 1, true))
toys:play({
    { "check ladder", expect = "rusted solid" },
    { "look beneath workbench", expect = "oil can" },
    { "pick up oil can", expect = "reach into a rusted hinge" },
    { "use oil can on ladder", expect = "loosens with a satisfying creak" },
    { "climb ladder", expect = "storage loft" },
    { "look in box", expect = "closed" },
    "down", "east", "wind up nutcracker", "climb makeshift steps",
    { "open up display case", expect = "music box is within reach" },
    { "check in display case", expect = "a brave tin soldier and a silver music box" },
    "take music box",
    { "look inside display case", expect = "a brave tin soldier" },
})
assert(not toys.output:find("silver music box", 1, true), toys.output)
toys:play({
    "take tin soldier", "down", "west", "north", "east", "east",
    "look at red mailbox", "take red scarf", "west", "south",
    { "check out scraps", expect = "doll" },
    "take doll head", "give doll head to scrap cart", "east",
    "give scarf to fox", "chat with fox about tolliver",
    "take workshop key", "west", "north", "west", "south",
    "climb ladder", "wind old clock", "down", "enter old clock",
    "check desk",
    { "read plans", expect = "workshop key beside a keyhole in the heart" },
    "down", "wind heart with workshop key",
    "place tin soldier beside heart",
    { "place music box beside heart", expect = "Pip has restored the heart of Wrenfold" },
})
print("ok - natural typed commands in all four Read with Kids stories")
