-- Exercise both directions of every surviving route in the compact hearing.
local Walk = require("tests.story_walk")
local walk = Walk.new("books.the-midnight-ledger.the-midnight-ledger")
local env = walk.env

local function at(room)
  assert(env.HERE == env[room], "expected " .. room .. ", got " .. tostring(env.HERE))
end
local function trip(out, destination, back, origin)
  walk:play({out})
  at(destination)
  walk:play({back})
  at(origin)
end

at("VESTIBULE")
trip("east", "CLOAKROOM", "west", "VESTIBULE")
walk:play({"north"})
at("CHAMBER")
trip("west", "SCALEHOUSE", "east", "CHAMBER")
trip("east", "RECORDS", "west", "CHAMBER")
trip("north", "REGISTRY", "south", "CHAMBER")
walk:play({"east"})
at("RECORDS")
trip("north", "CAGE", "south", "RECORDS")
walk:play({"west", "south"})
at("VESTIBULE")
print("ok - Midnight Ledger seven-room route round trips")
