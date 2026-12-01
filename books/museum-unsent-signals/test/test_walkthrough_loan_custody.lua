local Walk = require("tests.story_walk")
local module = "books.museum-unsent-signals.museum-unsent-signals"
local w = Walk.new(module, 97)
local e = w.env
local function expect(command, fragment)
  local out = w:command(command)
  assert(out:find(fragment, 1, true), command .. " expected " .. fragment .. ": " .. out)
  return out
end
local function choose(command)
  local state = w.game:resume("choices")
  assert(state.ok, state.error)
  for _, choice in ipairs(state.choices) do
    if choice.command == command then
      local selection = w.game:resume("choice-select:" .. choice.id)
      assert(selection.ok and selection.command == command)
      return w:command(selection.command)
    end
  end
  error("Reader offers no " .. command)
end

w:play({"east", "east", "north"})
expect("examine mira", "without putting the tape down")
expect("ask mira about loan", "gallery only needs to know")
expect("examine slip", "CUSTODY DRAWER")
expect("read slip", "borrower has no field")
assert(choose("east"):find("wool-lined bench", 1, true))
expect("examine case", "Blue ties")
expect("examine earcap", "shallow crescent")
expect("touch earcap", "soft at the folds")
w:play({"take case", "north"})
expect("examine label", "DUE BACK.")
expect("turn label", "captive on its spring")
w:command("west")
expect("examine drawer", "rest is empty")
expect("put case in drawer", "open lid catches")
expect("close case", "Closed.")
expect("put case in drawer", "hear a plate turn")
assert(e.INQ(e.MS_LOAN_CASE, e.MS_CUSTODY_DRAWER))

local checkpoint = os.tmpname()
local ok, errorText = pcall(function()
  assert(e.SAVE(checkpoint))
  expect("open case", "The wall leaves no room for the lid to swing")
  w:command("east")
  expect("read label", "came back without knowing")
  w:play({"south", "west"})
  expect("ask mira about loan", "a date by that, not a name")
  w:command("north")
  expect("take case", "label turns back")
  w:command("open case")
  expect("examine earcap", "shallow crescent")
  w:command("east")
  expect("look", "reads DUE BACK")

  assert(e.RESTORE(checkpoint))
  assert(e.HERE == e.MS_RETURN_LOCK)
  assert(e.INQ(e.MS_LOAN_CASE, e.MS_CUSTODY_DRAWER) and not e.FSETQ(e.MS_LOAN_CASE, e.OPENBIT))
  w:command("east")
  expect("look", "reads RETURNED")
  expect("read enamel label", "display is deliberately empty")

  -- After the independent loan returns, the original private signal still
  -- requires the lens/shape and the spool. Let the two experiments diverge.
  w:play({"south", "west", "south", "west", "tilt lens", "take spool", "west", "north"})
  expect("put spool in reading basin", "starts to turn")
  expect("push audition stud", "private return register")
  expect("push memorial key", "ENDING: A MINUTE FOR THE LIVING")
  assert(w.finishes == 1 and e.MUSEUM_END == 2)
end)
os.remove(checkpoint)
assert(ok, errorText)
print("Museum: custody survives save/restore with no label state to drift; the original memorial ending still works")
