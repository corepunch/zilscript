local Hero = require("books.blackout-at-meridian.test.hero")
local function choice(h, id)
  local e = h.env
  local before = e.MOVES
  local choices = h.w.game:resume("choices")
  assert(type(choices) == "table" and choices.ok and e.MOVES == before)
  for _, row in ipairs(choices.choices) do
    if row.id == id then
      local selected = h.w.game:resume("choice-select:" .. id)
      assert(selected.ok and selected.command == row.command)
      return selected.command
    end
  end
end

local h = Hero.new()
h:force(1)
h:start("arc")
h:expect(assert(choice(h, "bridge.ask.cable")), "Clip the orange strap")
h:send("take rescue strap")
h:send("tie strap to rails")
h:expect("rescue passengers", "Karma +10")
h:expect("east", "inspection lamp")
assert(not h.env.MD_LAMP_AIMED)
h:expect("throw coin at lamp", "coin") -- a wrong tool cannot change the lamp
assert(not h.env.MD_LAMP_AIMED)
assert(choice(h, "relay.lamp.inspect"))
h:expect(assert(choice(h, "relay.lamp.aim")), "red eye follows it")
assert(choice(h, "relay.lamp.reset"))
h:expect(assert(choice(h, "relay.bypass")), "without a shot")
assert(#h.reports == 0 and h:state().health == 90)
h:send("west")
assert(not choice(h, "bridge.answer"))
h:expect(assert(choice(h, "bridge.ask.station")), "My lot can use the river stairs now")
local path = os.tmpname()
local ok, err = pcall(function()
  assert(h.env.SAVE(path))
  h:expect("listen", "Two knocks climb")
  h:expect(assert(choice(h,"bridge.answer")), "see him smile")
  assert(h.env.RESTORE(path) and h.env.MD_BRIDGE_CALL == 0)
  h:expect("listen to rescue crew", "Two knocks climb")
  h:expect(assert(choice(h, "bridge.answer")), "see him smile")
  assert(not choice(h, "bridge.answer"))
end)
os.remove(path)
assert(ok, err)
h:force(100)
h:send("east")
h:finishCity(1)
assert(h.w.finishes == 1 and h.output:find("THE END: THE LIGHTS OF MERIDIAN", 1, true))
print("ok - Prepared Arc makes both rescues without rolls, tests reader cards and restore, and reaches the city ending")
