-- Exercise localized optional choices through the same parser as typed play.
local Walk = require("tests.story_walk")
local cases = {{"WT_LAMP_PLATFORM","WT_SCARRED_CLAMP"},{"WT_TAPER_ALLEY","WT_PAINT_STIRRER"},{"WT_WAX_IMPRESSIONS","WT_DOUBLE_MOULD"},{"WT_FINGERTIP_RAIL","WT_LEATHER_GUARD"},{"WT_DUCK_FRAMING_BOARD","WT_BENT_CALIPER"},{"WT_AXLE_SLOT","WT_PEG_GAUGE"},{"WT_APRON_TURN","WT_PAPER_PATTERN"},{"WT_PAINT_DRYING_BAY","WT_BLUE_COUNTERWEIGHT"},{"WT_DUCK_TEST_TRACK","WT_ADJUSTABLE_RAMP"},{"WT_PATTERN_CUPBOARD","WT_DIVIDERS_COMB"},{"WT_DUCK_RELEASE_BAY","WT_SPRING_CATCH"},{"WT_SANDING_POCKET","WT_FELT_BRUSH"},{"WT_LADDER_OF_AMBER","WT_LACED_RUNG"},{"WT_PAINTED_LANTERN_STEP","WT_YELLOW_LENS"},{"WT_SPARROW_LEDGE","WT_SEED_TRAY"},{"WT_KEEPER_S_REST","WT_KEEPER_LOG"},{"WT_STAINED_PANE_GALLERY","WT_MILKY_PANE"},{"WT_SIGNAL_MIRROR","WT_TILTED_MIRROR"},{"WT_BLUE_WICK_BOX","WT_WICK_DRUM"},{"WT_CROSS_DRAFT_STOP","WT_SPRUNG_SHUTTER"},{"WT_LOW_LAMP_PLATFORM","WT_STRANDED_CHAIN"},{"WT_SWALLOW_GLASS","WT_CEDAR_PLUG"},{"WT_LANTERN_BLESSING","WT_DOUBLE_CATCH"},{"WT_GABLE_CUP","WT_CHINA_CUP"},{"WT_WARM_POST_STEP","WT_HINGED_SLOT"},{"WT_SNOW_STAIRS","WT_CHALK_ROUTE"},{"WT_TWINE_COUNTER","WT_RED_SPOOL"},{"WT_DEAD_LETTER_SHELF","WT_BLUE_LEDGER"},{"WT_SORTING_BENCH","WT_THIN_FLAP"},{"WT_EMPTY_NAMEBOARD","WT_BLANK_SLIDER"},{"WT_REPLY_STAIR","WT_STAMP_PAD"},{"WT_PARCEL_BEND","WT_BRASS_GUIDE"},{"WT_FORWARDING_CLOCK","WT_RED_LEVER"},{"WT_GLUE_KITCHEN","WT_COOL_GLUEPOT"},{"WT_NIGHT_DISPATCH","WT_WOODEN_MOUTH"},{"WT_PAPER_MILL_SILL","WT_ROLLER_FRAME"},{"WT_SWARF_STOOP","WT_RUNG_CRADLE"},{"WT_ODD_PARTS_HOOK","WT_WHISKER_BRUSH"},{"WT_BROKEN_TROT_LEDGER","WT_CHECKED_LEDGER"},{"WT_CROOKED_HOOP_ALLEY","WT_WOBBLE_FRAME"},{"WT_BENT_AXLE_TENT","WT_CAST_SOCKET"},{"WT_PIVOTING_RACK","WT_PIVOT_PIN"},{"WT_LAMP_OIL_DRAIN","WT_FELT_FILTER"},{"WT_WOOL_CRATE","WT_WOOL_PAD"},{"WT_MULE_TRIAL_PEN","WT_SHORT_JACK"},{"WT_FIRST_STEP_BEND","WT_COUNTER_MAT"},{"WT_KNEE_HIGH_GATE","WT_SIDE_BOLT"},{"WT_BRUSH_RINSE","WT_PASTE_JAR"},{"WT_RAFTER_NOOK","WT_WOVEN_HASP"},{"WT_COSTUME_SILL","WT_WOODEN_SLIPPER"},{"WT_NAMES_ON_THE_BEAM","WT_NOTCHED_CAST_LIST"},{"WT_SOUNDING_SILL","WT_PAPER_CONE"},{"WT_DANCER_S_HOOK","WT_IRON_COSTUME_HOOK"},{"WT_WING_PULLEY","WT_HIDDEN_PULLEY"},{"WT_FOXTAIL_MAT","WT_EMBROIDERED_TAIL"},{"WT_CORNER_PROMPT","WT_BACKED_CUE"},{"WT_HALF_LIGHT_STAGE","WT_DIMMER_TONGUE"},{"WT_ROLL_OF_APPLAUSE","WT_SOFT_STOPPER"},{"WT_CURTAIN_RETURN","WT_PADDED_CLEAT"},{"WT_SEAT_CUSHION","WT_VELVET_SCRAP"}}
for _, carrying in ipairs({ false, true }) do
 local walk=Walk.new("books-de.wondertown.wondertown",97)
 local e=walk.env
 if carrying then
  for _,id in ipairs({"OIL_CAN","DOLL_ARM","TIN_SOLDIER","MUSIC_BOX","SCARF","WORKSHOP_KEY"}) do e.MOVE(e[id],e.WINNER) end
 end
 for _,v in ipairs(cases) do
  local room,obj=assert(e[v[1]],v[1]),assert(e[v[2]],v[2])
  e.HERE=room;e.MOVE(e.WINNER,room)
  local found = 0
  for _,choice in ipairs(e.COMPANION_QUERY().choices) do
   if choice.id:match('^wt%..+%.inspect$') or choice.id:match('^wt%..+%.action$') then
    found = found + 1
    local selected=assert(e.COMPANION_SELECT(choice.id));assert(selected.ok,choice.id)
    local out=walk.game:resume(selected.command) or ''
    assert(not out:find('Ich kenne',1,true) and not out:find('Was meinst du:',1,true)
     and not out:find('nichts davon sehen',1,true) and not out:find('Was möchtest du',1,true),choice.id..': '..out)
    assert(e.PRSO==obj,choice.id..' resolved to the wrong object: '..out)
   end
  end
  assert(found == 2, v[1] .. " should offer its two object actions")
 end
end
print("ok - German Wondertown optional choices select their objects")

-- Confirm every offered move names the room actually reached.
local nav=Walk.new("books-de.wondertown.wondertown",97)
local e=nav.env
for _,v in ipairs(cases) do
 local room=assert(e[v[1]],v[1]);e.HERE=room;e.MOVE(e.WINNER,room)
 local choices=e.COMPANION_QUERY().choices
 local found=0
 for _,choice in ipairs(choices) do
  if choice.id:match('^wt%.') and choice.group=='move' then
   found=found+1;e.HERE=room;e.MOVE(e.WINNER,room)
   local selected=assert(e.COMPANION_SELECT(choice.id));assert(selected.ok,choice.id)
   nav.game:resume(selected.command)
   local target=e.GETP(e.HERE,e.PQDESC)
   assert(e.HERE~=room and choice.label=="Weiter: "..target, choice.id.." names "..choice.label.." but reaches "..tostring(target))
  end
 end
 assert(found>0,v[1].." should offer a route")
end
print("ok - German Wondertown optional navigation names match destinations")
