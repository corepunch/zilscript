local module = "books.pocket-weather.pocket-weather"
local regions={
{anchor={"north","up","west","up"}, stages={4,5,2,8}, flags={"PW_COPPER_DISH_DONE","PW_DOUBLE_POINTER_DONE","PW_ROOF_SPYGLASS_DONE","PW_GREEN_STAMP_DONE"}, rooms={
{"PW_GUTTER_CROWN","Gutter Crown","tin pennant","turn tin pennant","The pennant shows a windy-side arrow and a still-side dot. It ought to show both, not point forever.","The dot comes out of the knot first. For a moment it points straight at you.","pw.1.1",{{"north","PW_EAVES_OBSERVATORY"},{"east","PW_VANE_NEEDLEHOUSE"},{"south","PW_ROOF_SIGNAL_DESK"},{"west","PW_SWALLOW_LANDING"},{"down","ROOKERY"}}},
     {},
{"PW_EAVES_OBSERVATORY","Eaves Observatory","roof spyglass","turn roof spyglass","Through the glass you can see a child cover both ears when the drummer practices. The needlehouse lets you send a warning the drummer can see.","You turn the glass down until the drummer is out of it and the child is still there.","pw.1.2",{{"south","PW_GUTTER_CROWN"},{"north","PW_PIGEON_POST"},{"west","PW_APRON_SHELF"}}},
     {"north"},
{"PW_PIGEON_POST","Pigeon Post","wicker pouch","search wicker pouch","One tag says HOME on both sides. These deliveries bring their own answers back.","The tiny appeal inside is written in seed prints: less noise at noon, please.","pw.1.3",{{"south","PW_EAVES_OBSERVATORY"},{"east","PW_ECHO_CORNICE"}}},
     {"north","north"},
{"PW_ECHO_CORNICE","Echo Cornice","copper dish","listen to copper dish","Aster fitted the dish so signals could be heard across the roofs. The brass label asks for one quiet signal, not a louder one.","The dish throws back one knock, then two. The second pair is someone answering, not your echo.","pw.1.4",{{"west","PW_PIGEON_POST"},{"south","PW_VANE_NEEDLEHOUSE"}}},
     {"east","north"},
{"PW_VANE_NEEDLEHOUSE","Vane Needlehouse","double pointer","turn double pointer","One arm marks wind; the other faces the people who must see STOP. The echo dish tells you whether the second line reaches them.","You set the STOP arm to cross the rooftops instead of the sky.","pw.1.5",{{"north","PW_ECHO_CORNICE"},{"west","PW_GUTTER_CROWN"},{"east","PW_SKYLIGHT_TURN"}}},
     {"east"},
{"PW_SKYLIGHT_TURN","Skylight Turn","wooden wedge","push wooden wedge","The wedge is cut with the grain so the roof can swell in rain without breaking the glass.","You seat the wedge a finger deeper. The pane can shiver without clattering now.","pw.1.6",{{"west","PW_VANE_NEEDLEHOUSE"},{"south","PW_KITE_LOFT"}}},
     {"east","east"},
{"PW_KITE_LOFT","Kite Loft","orange bridle","pull orange bridle","The crew ties one wide loop that anyone in mittens can find. They do not tie a knot that only one person knows.","You pull the release end. The loose loop slides clear without a struggle.","pw.1.7",{{"north","PW_SKYLIGHT_TURN"},{"west","PW_ROOF_SIGNAL_DESK"}}},
     {"south","east"},
{"PW_ROOF_SIGNAL_DESK","Roof Signal Desk","green stamp","press green stamp","This is the roof crew's copy of the stop signal. The needlehouse pointer and the witness in the spyglass need to agree before you stamp it.","A bright green stop square appears on the paper. Aster studies it upside down, then carries the copy to the square.","pw.1.8",{{"east","PW_KITE_LOFT"},{"north","PW_GUTTER_CROWN"},{"south","PW_GULL_STEP"}}},
     {"south"},
{"PW_GULL_STEP","Gull Step","lead sill","rub lead sill","The sunny end is smooth from small hands; the shady end carries the ridges that make a secure grip.","You sweep grit from the ridge. The next person across won't have to feel for it in the fog.","pw.1.9",{{"north","PW_ROOF_SIGNAL_DESK"},{"west","PW_QUIET_SERVICE_WALK"}}},
     {"south","south"},
{"PW_QUIET_SERVICE_WALK","Quiet Service Walk","black link","touch black link","The heavy link keeps most of the vibration at this end instead of sending it into the desks below.","You cup the link. For one beat, the pencil upstairs doesn't roll.","pw.1.10",{{"east","PW_GULL_STEP"},{"north","PW_SWALLOW_LANDING"}}},
     {"west","south"},
{"PW_SWALLOW_LANDING","Swallow Landing","reed mat","move reed mat","The roof crew walks on reed instead of tin here. The swallow nest underneath has an undisturbed feather lining.","Dust slides out in a narrow fan. You lay the mat back without hitting the rail.","pw.1.11",{{"south","PW_QUIET_SERVICE_WALK"},{"east","PW_GUTTER_CROWN"},{"north","PW_APRON_SHELF"}}},
     {"west"},
{"PW_APRON_SHELF","Apron Shelf","felt stop","push felt stop","It fits between the flap and the frame. A good stop is something soft in exactly the right place.","The flap closes as quietly as a big book set down flat.","pw.1.12",{{"south","PW_SWALLOW_LANDING"},{"east","PW_EAVES_OBSERVATORY"}}},
     {"north","west"},
}},
{anchor={"north","east","down"}, stages={3,10,5,11}, flags={"PW_WHITE_DIPSTICK_DONE","PW_CARVED_DIVIDER_DONE","PW_COPPER_DIVERTER_DONE","PW_TIN_NOTICE_DONE"}, rooms={
{"PW_SILL_OF_TWELVE_SAUCERS","Sill of Twelve Saucers","cracked saucer","turn cracked saucer","Children used the rings to compare how much landed at different levels. Water cannot tell whether a mark is official.","You turn the crack uphill. This time the saucer holds enough for one thirsty moth.","pw.2.1",{{"north","PW_DOWNPOUR_STAIR"},{"east","PW_BURROW_LOOKOUT"},{"nw","PW_BEND_NOTICE"},{"up","GARDEN"}}},
     {},
{"PW_DOWNPOUR_STAIR","Downpour Stair","knotted grip","pull knotted grip","A single knot means deep water. There are three knots on the bottom step; a fast rain once made the stairs a little waterfall.","The grip still carries the weight of a hand. You move its loose end out of the sand.","pw.2.2",{{"south","PW_SILL_OF_TWELVE_SAUCERS"},{"up","PW_ROOT_MEASURE"}}},
     {"north"},
{"PW_ROOT_MEASURE","Root Measure","white dipstick","read white dipstick","The low notch marks slow watering for roots. The high one is where burrow mouths flood.","You rub off just enough dirt to read both names. The high notch actually says MICE, not MAX.","pw.2.3",{{"down","PW_DOWNPOUR_STAIR"},{"east","PW_LICHEN_DOCK"}}},
     {"north","up"},
{"PW_LICHEN_DOCK","Lichen Dock","wooden float","push wooden float","The float slips easily toward the lower garden and sticks on the narrow way back. The land is lower down there, not the other way around.","You send it to the end of its tether. The lower branch takes it gently around the curve.","pw.2.4",{{"west","PW_ROOT_MEASURE"},{"down","PW_RUNNEL_FORK"}}},
     {"north","up","east"},
{"PW_RUNNEL_FORK","Runnel Fork","copper diverter","turn copper diverter","Set low when the dipstick says roots and the sand table says a safe direction. A high setting floods the lookout at the far bend.","The diverter settles at the low notch. Only a bead of test water reaches each branch.","pw.2.5",{{"up","PW_LICHEN_DOCK"},{"east","PW_SLUG_VERGE"}}},
     {"east","north","west"},
{"PW_SLUG_VERGE","Slug Verge","shard footbridge","touch shard footbridge","A painted toe on the tile marks the way for an animal small enough to disappear under a raindrop.","The tile shifts downward at the near edge. You slide a dry leaf under it and it holds.","pw.2.6",{{"west","PW_RUNNEL_FORK"},{"south","PW_BURROW_LOOKOUT"}}},
     {"east","north"},
{"PW_BURROW_LOOKOUT","Burrow Lookout","reed snorkel","listen to reed snorkel","A fact in tiny letters near the top: two grown mice and a nursery live below this line.","Someone below is teaching someone smaller to whistle. They keep coming in on one another's notes.","pw.2.7",{{"north","PW_SLUG_VERGE"},{"south","PW_DROPLET_KILN"},{"west","PW_SILL_OF_TWELVE_SAUCERS"}}},
     {"east"},
{"PW_DROPLET_KILN","Droplet Kiln","unglazed cup","smell unglazed cup","Damp clay smells like earth just before rain. An unglazed cup leaks slowly instead of spilling all at once.","You find the oldest smell at the inside rim: wet earth and something like a ripe pear.","pw.2.8",{{"north","PW_BURROW_LOOKOUT"},{"west","PW_WEB_TOLL"}}},
     {"east","south"},
{"PW_WEB_TOLL","Web Toll","spider ladder","listen to spider ladder","Each of the lower strings goes tight and slack like a different note when a little water passes.","You hear two thin notes together when a beetle climbs onto the upper strings.","pw.2.9",{{"east","PW_DROPLET_KILN"},{"north","PW_FLOOD_TABLE"}}},
     {"east","south","west"},
{"PW_FLOOD_TABLE","Flood Table","carved divider","push carved divider","The last cloud's drop went over the low bend in the foreground. The nursery should have been marked there.","One marble follows the left channel and stops short of a row of seed husks. That is the safe route.","pw.2.10",{{"south","PW_WEB_TOLL"},{"west","PW_BEND_NOTICE"}}},
     {"nw","east"},
{"PW_BEND_NOTICE","Bend Notice","tin notice","raise tin notice","The old signal points above burrow level. At the fork, turn the copper diverter to send the water low. Then come back and raise the tin notice so the crews open only the lower route.","The notice rolls upright. At the lower bend a mouse waves with both paws, then ducks back in.","pw.2.11",{{"east","PW_FLOOD_TABLE"},{"south","PW_SUNDEW_BASIN"},{"se","PW_SILL_OF_TWELVE_SAUCERS"}}},
     {"nw"},
{"PW_SUNDEW_BASIN","Sundew Basin","tiny reservoir","listen to tiny reservoir","The reservoir's broken clock collects moisture one drop late. The extra time lets insects crawl out before the next drop.","You hear a single drop make a long, clear note against the far side.","pw.2.12",{{"north","PW_BEND_NOTICE"}}},
     {"nw","south"},
}},
{anchor={"west","down"}, stages={3,6,8,11}, flags={"PW_COOLING_PLATE_DONE","PW_GLASS_BOB_DONE","PW_RUBBER_GASKET_DONE","PW_STRIPED_OVEN_DOOR_DONE"}, rooms={
{"PW_CINDER_VESTIBULE","Cinder Vestibule","ash poker","rub ash poker","Its handle is clean only where a small hand could reach. Someone shorter than you takes care of these coals.","You find a shallow dent shaped like a thumb on the grip.","pw.3.1",{{"west","PW_DOUGH_RAMP"},{"north","PW_STEAM_BALANCE"},{"east","PW_KNEADING_LEDGE"},{"up","KITCHEN"}}},
     {},
{"PW_DOUGH_RAMP","Dough Ramp","oiled wheel","turn oiled wheel","The wheel once hauled bread uphill. Now it lets the baker decide how fast heat rises.","You turn it just far enough to see flour ripple back down the track.","pw.3.2",{{"east","PW_CINDER_VESTIBULE"},{"west","PW_LOAF_LABORATORY"}}},
     {"west"},
{"PW_LOAF_LABORATORY","Loaf Laboratory","cooling plate","read cooling plate","LOUD makes a hard crust. A steady leak makes a warm loaf. Underneath that: stop and listen before adding heat.","The letters appear in the flour as you wet a fingertip and draw it across the plate.","pw.3.3",{{"east","PW_DOUGH_RAMP"},{"north","PW_FLUE_FORK"}}},
     {"west","west"},
{"PW_FLUE_FORK","Flue Fork","bronze valve","turn bronze valve","Open the cool limb part way and leave the dry limb shut. Somebody scratched a bread-shaped mark on the dial.","You feel a pulse pass under the handle into the cool pipe.","pw.3.4",{{"south","PW_LOAF_LABORATORY"},{"north","PW_BUTTER_SHELTER"}}},
     {"west","west","north"},
{"PW_BUTTER_SHELTER","Butter Shelter","linen curtain","pull linen curtain","A hem stitched with three different threads makes this a repair, not a replacement. The old holes are still square.","You draw the cloth across without catching the narrowest hem.","pw.3.5",{{"south","PW_FLUE_FORK"},{"east","PW_STEAM_BALANCE"}}},
     {"north","west"},
{"PW_STEAM_BALANCE","Steam Balance","glass bob","turn glass bob","The bob rotates until steam leaks quietly along the edge. Pip's plate explains why the loud setting is never better.","You slide the glass toward the quiet edge. Air slips through the gap without a whistle.","pw.3.6",{{"west","PW_BUTTER_SHELTER"},{"east","PW_CRUMB_CHUTE"},{"north","PW_KETTLE_LISTENING_STOP"},{"south","PW_CINDER_VESTIBULE"}}},
     {"north"},
{"PW_CRUMB_CHUTE","Crumb Chute","wire sieve","move wire sieve","A spare peg lets crumbs slip outside without sending larger seeds down the flue.","The crumbs rustle through, but both seeds stay.","pw.3.7",{{"west","PW_STEAM_BALANCE"},{"south","PW_PROOFING_GALLERY"}}},
     {"north","east"},
{"PW_PROOFING_GALLERY","Proofing Gallery","rubber gasket","push rubber gasket","The gasket holds only once the steam balance is set low. Fitting it sooner would trap the pressure.","You seat it evenly. Two tiny gusts become a steady breath that doesn't shake the rail.","pw.3.8",{{"north","PW_CRUMB_CHUTE"},{"south","PW_KNEADING_LEDGE"}}},
     {"east","north"},
{"PW_KNEADING_LEDGE","Kneading Ledge","notched paddle","rub notched paddle","Each notch is too small for a baker's thumb, exactly the size of a cloud ribbon notch.","You rub off a spot of flour and free the old notch underneath.","pw.3.9",{{"north","PW_PROOFING_GALLERY"},{"east","PW_SILVER_COIL"},{"west","PW_CINDER_VESTIBULE"}}},
     {"east"},
{"PW_SILVER_COIL","Silver Coil","silver coil","listen to silver coil","The liquid running here is already cool again. The sound is the vapor losing heat, not the baking getting hotter.","A low ping runs round one turn and stops.","pw.3.10",{{"west","PW_KNEADING_LEDGE"},{"north","PW_TEST_OVEN"}}},
     {"east","east"},
{"PW_TEST_OVEN","Test Oven","striped oven door","open striped oven door","Open the shallow vent only after the gasket holds. A vigorous blast would spoil the tender biscuit that proves the setting.","The vent gives one sigh, and a biscuit the shape of a comma slides onto the cooling shelf.","pw.3.11",{{"south","PW_SILVER_COIL"},{"nw","PW_KETTLE_LISTENING_STOP"}}},
     {"north","north","se"},
{"PW_KETTLE_LISTENING_STOP","Kettle Listening Stop","wooden cup","lift wooden cup","The cup is made of wood because metal would send the noise down all twelve rafters.","You lift the cup a little way. The blurt of steam makes you put it back quite quickly.","pw.3.12",{{"se","PW_TEST_OVEN"},{"south","PW_STEAM_BALANCE"}}},
     {"north","north"},
}},
{anchor={"south","up"}, stages={9,4,6,11}, flags={"PW_WOOL_BOOKMARK_DONE","PW_FROSTED_VIEWING_PANE_DONE","PW_CROOKED_LETTER_DONE","PW_BRASS_CATCH_DONE"}, rooms={
{"PW_INTAKE_RAIL","Intake Rail","folded intake form","read folded intake form","Here are spaces for Forecaster, Witness and Date. The sky is only a place to put a stamp.","You pencil a small fourth corner for Nimbus. It will be hard to claim there wasn't room.","pw.4.1",{{"east","PW_UNMAILED_TRAY"},{"nw","PW_QUIET_INDEX"},{"south","PW_FOOTNOTE_PRESS"},{"sw","PW_PROOF_BENCH"},{"down","ARCHIVE"}}},
     {},
{"PW_UNMAILED_TRAY","Unmailed Tray","unmailed tray","search unmailed tray","All three slips were sent back to the children who wrote them. Their content was judged too small to file.","Two have the same corner folded down. They probably came from the same little hand.","pw.4.2",{{"west","PW_INTAKE_RAIL"},{"north","PW_CARBON_STAIR"}}},
     {"east"},
{"PW_CARBON_STAIR","Carbon Stair","wax carbon sheet","rub wax carbon sheet","The copied line is still there if the top sheet is gone. The numbers in the stamp don't copy well, but the words do.","You bring up the last word, pause. Its descender is deeper than the rest of the letters.","pw.4.3",{{"south","PW_UNMAILED_TRAY"},{"east","PW_WATERMARK_WELL"}}},
     {"east","north"},
{"PW_WATERMARK_WELL","Watermark Well","frosted viewing pane","turn frosted viewing pane","Use the child's witness wording to locate the misfiled report. The archive once sorted by size of voice, not subject.","The pane slides across the sheet. Behind the word DELAY is its real heading, REQUEST TO PAUSE.","pw.4.4",{{"west","PW_CARBON_STAIR"},{"up","PW_WEIGHT_SHELF"}}},
     {"east","north","east"},
{"PW_WEIGHT_SHELF","Weight Shelf","clay paperweight","lift clay paperweight","The artist has cut an open eye into the bottom. Even a very small cloud deserves to see where its papers go.","A dry ring of soot surrounds the eye. You turn the cloud right side up again.","pw.4.5",{{"down","PW_WATERMARK_WELL"},{"west","PW_TYPESET_CAGE"}}},
     {"east","north","east","up"},
{"PW_TYPESET_CAGE","Typeset Cage","crooked letter","press crooked letter","There is an empty space to read from left to right. A reversed date should not be printed as though it were public memory.","You put the Q down the right way. The reverse impression on the felt looks like a small ear.","pw.4.6",{{"east","PW_WEIGHT_SHELF"},{"west","PW_UNISSUED_SHELF"}}},
     {"nw","up","east"},
{"PW_UNISSUED_SHELF","Unissued Shelf","blank spine","open blank spine","The forecasters used to put clean copies in front of any that admitted a mistake. This was the coat they put on the mistakes.","An old forecast comes loose. It calls the sound of sobbing a minor interruption.","pw.4.7",{{"east","PW_TYPESET_CAGE"},{"down","PW_QUIET_INDEX"}}},
     {"nw","up"},
{"PW_QUIET_INDEX","Quiet Index","fringe index card","read fringe index card","Someone sorted this stack by effect: crops, people, and things that never put their names on a form.","You trace PEOPLE down to the small-print direction to the high witness shelf.","pw.4.8",{{"up","PW_UNISSUED_SHELF"},{"south","PW_HIGH_WITNESS_SHELF"},{"se","PW_INTAKE_RAIL"}}},
     {"nw"},
{"PW_HIGH_WITNESS_SHELF","High Witness Shelf","wool bookmark","pull wool bookmark","The attached sheet is light. It takes less courage to move it around the archive than to write it in the first place.","The bookmark brings down the child's penciled account: I ASKED FOR THE RAIN TO WAIT. NO ONE WROTE ME DOWN.","pw.4.9",{{"north","PW_QUIET_INDEX"},{"west","PW_FOOTNOTE_PRESS"}}},
     {"nw","south"},
{"PW_FOOTNOTE_PRESS","Footnote Press","ink roller","turn ink roller","The printmaker can only see the letters backward; the person outside sees them the right way round.","You roll a spot of ink onto the last letter. It makes an irregular mark exactly like a wet mitten.","pw.4.10",{{"east","PW_HIGH_WITNESS_SHELF"},{"up","PW_CORRECTION_SLOT"},{"north","PW_INTAKE_RAIL"}}},
     {"south"},
{"PW_CORRECTION_SLOT","Correction Slot","brass catch","pull brass catch","The archive accepts full corrections, not scraps of embarrassing history. Send the reversed heading and a correctly placed witness to the public file.","The catch clicks shut on the correction. It carries the small voice in the top line, not the bottom margin.","pw.4.11",{{"down","PW_FOOTNOTE_PRESS"},{"west","PW_PROOF_BENCH"}}},
     {"south","up"},
{"PW_PROOF_BENCH","Proof Bench","damp broadsheet","read damp broadsheet","The two blank inches were left for another account. Not an advertisement and not another official signature.","You find one hesitant first sentence written sideways: I could not quite hear.","pw.4.12",{{"east","PW_CORRECTION_SLOT"},{"ne","PW_INTAKE_RAIL"}}},
     {"sw"},
}},
{anchor={"north","north","east","up"}, stages={3,6,9,11}, flags={"PW_QUILT_TALLY_DONE","PW_CORK_KNOCKER_DONE","PW_OAK_SLIDER_DONE","PW_GREEN_NAME_PEG_DONE"}, rooms={
{"PW_HUSH_WALK","Hush Walk","wool line","touch wool line","The wool is strung loosely so birds will not get caught and children need not be lifted over it.","It dips at the touch, then comes to rest just above your wrist.","pw.5.1",{{"south","PW_SLEEPING_RAIL"},{"north","PW_SHELTER_KITCHENETTE"},{"east","PW_CAESURA_ARCH"},{"west","PW_WEST_BLANKET_STOP"},{"down","HOLLOW"}}},
     {},
{"PW_SLEEPING_RAIL","Sleeping Rail","shallow hush cup","listen to shallow hush cup","It carries noises from the rooms below and lets them come out a little later. No surprise noises should land here.","A very muffled hiccup makes its way through the cup and into your thumb.","pw.5.2",{{"north","PW_HUSH_WALK"},{"east","PW_COT_ALCOVE"}}},
     {"south"},
{"PW_COT_ALCOVE","Cot Alcove","quilt tally","read quilt tally","The shelter counts visitors with bright stitches. The last bright stitch has a note: ask before thunder, even an imitation.","You trace the final stitch. Someone wrote PLEASE ASK before making their thumbprint.","pw.5.3",{{"west","PW_SLEEPING_RAIL"},{"up","PW_PAPER_WEATHER_THEATER"}}},
     {"south","east"},
{"PW_PAPER_WEATHER_THEATER","Paper Weather Theater","miniature drum","knock on miniature drum","There is a child's thumb mark on the muted side. Practice rain can be quiet without being pretend.","You tap one soft note. Nothing behind the stage flinches.","pw.5.4",{{"down","PW_COT_ALCOVE"},{"west","PW_SHADE_FRAME"}}},
     {"south","east","up"},
{"PW_SHADE_FRAME","Shade Frame","quiet canopy","pull quiet canopy","It is big enough for a group of people to wait beneath, and small enough to lower before rain.","You pull it down and find a clear strip where people started to sit yesterday.","pw.5.5",{{"east","PW_PAPER_WEATHER_THEATER"},{"north","PW_SOFT_KNOCK_STOP"}}},
     {"south","east","up","west"},
{"PW_SOFT_KNOCK_STOP","Soft Knock Stop","cork knocker","knock on cork knocker","The instruction under the knocker says quiet does not mean silence. Three taps if you'd like to be heard.","The cork rings three soft knocks; a hand slides the inside hush bolt with no sudden noise.","pw.5.6",{{"south","PW_SHADE_FRAME"},{"east","PW_RAIN_MANTEL"}}},
     {"east","up","west"},
{"PW_RAIN_MANTEL","Rain Mantel","dry mirror","rub dry mirror","Water has left a pale outline around a bare patch. A face as small as the missing reflection was here before.","You clean a strip enough to see your eyes, and move aside when it gets too bright.","pw.5.7",{{"west","PW_SOFT_KNOCK_STOP"},{"down","PW_CAESURA_ARCH"}}},
     {"east","up"},
{"PW_CAESURA_ARCH","Caesura Arch","chalk mark","rub chalk mark","People stop here before finishing a sentence. The comma is small enough to smudge out and draw again.","You soften the outer edge with a finger. The pause is still there.","pw.5.8",{{"up","PW_RAIN_MANTEL"},{"north","PW_PAIRING_PLACE"},{"west","PW_HUSH_WALK"}}},
     {"east"},
{"PW_PAIRING_PLACE","Pairing Place","oak slider","push oak slider","A quiet visitor slides this after the approved knock. It makes a private cue visible outside without turning it into a public announcement.","The oak bars separate. A bright patch reaches the child shelter slowly enough that no one turns away.","pw.5.9",{{"south","PW_CAESURA_ARCH"},{"west","PW_SHELTER_KITCHENETTE"}}},
     {"north","east"},
{"PW_SHELTER_KITCHENETTE","Shelter Kitchenette","chipped teapot","smell chipped teapot","The steam smells sweet. The pot wasn't set aside because it leaks; it was left for whoever chooses to stay.","The warmth reaches your cheek before any scent reaches your nose.","pw.5.10",{{"east","PW_PAIRING_PLACE"},{"west","PW_CONSENT_BOARD"},{"south","PW_HUSH_WALK"}}},
     {"north"},
{"PW_CONSENT_BOARD","Consent Board","green name peg","turn green name peg","Fitted after the shelter agrees, this means wait for a question and leave room for a no. It does not mean that quiet visitors want no visitors.","You turn it into the open space between the drawings. No one puts it under YES or NO.","pw.5.11",{{"east","PW_SHELTER_KITCHENETTE"},{"south","PW_WEST_BLANKET_STOP"}}},
     {"north","west"},
{"PW_WEST_BLANKET_STOP","West Blanket Stop","patched blanket","touch patched blanket","Its patches all show hands facing open-side-up. The hands never touch the edges of the picture.","Your fingers find yesterday's warmth where the blanket doubled back on itself.","pw.5.12",{{"north","PW_CONSENT_BOARD"},{"east","PW_HUSH_WALK"}}},
     {"west"},
}}
}
local Walk = require("tests.story_walk")
local function text(out, expected, detail)
    assert(out:find(expected,1,true), detail .. ": " .. out)
end
local function play(w,commands)
    for _,c in ipairs(commands) do w:command(c) end
end
local function reenter(region)
    local w=Walk.new(module)
    play(w,region.anchor)
    return w
end
local reverse={up="down",down="up",north="south", south="north", west="east", east="west", ne="sw", sw="ne", nw="se", se="nw"}
local rooms, objects, actions, cards, exits=0,0,0,0,0
local function select(w,key,expected)
    local choice=w.env.COMPANION_SELECT(key)
    assert(choice.ok, key)
    assert(choice.command==expected,key..": "..tostring(choice.command))
    return w:command(choice.command)
end
for regionIndex,region in ipairs(regions) do
    local function at(w,i)
        local r=region.rooms[i*2-1]
        local route=region.rooms[i*2]
        play(w,route)
        assert(w.env.HERE==w.env[r[1]],module..": failed to reach "..r[2].." ("..w.output..")")
        return r
    end
    local stage={}
    for i,n in ipairs(region.stages) do stage[n]=i end
    for i=1,#region.rooms/2 do
        local w=reenter(region)
        local r=at(w,i)
        assert(w:command("look"):lower():find(r[3]:lower(),1,true),r[1].." focal fixture missing from prose")
        local query=w.env.COMPANION_QUERY()
        assert(query.ok,tostring(query.error))
        text(select(w,r[7]..".inspect","examine "..r[3]),r[5],r[1].." inspect card")
        if r[1]=="PW_BEND_NOTICE" then
            text(w:command("read tin notice"),r[5],"writing on the bend notice")
            assert(not w.env.PW_TIN_NOTICE_DONE,"reading the notice cannot raise it")
        end
        cards=cards+1
        local out=select(w,r[7]..".action",r[4])
        local progress=stage[i]
        if progress and progress>1 then
            assert(not w.env[region.flags[progress]],r[1].." bypassed prerequisite")
            assert(not out:find(r[6],1,true),r[1].." printed success too soon")
        else
            text(out,r[6],r[1].." action")
            if progress then assert(w.env[region.flags[progress]],r[1].." did not advance") end
        end
        local from=w.env.HERE
        local moves={}
        for _,c in ipairs(w.env.COMPANION_QUERY().choices) do moves[c.id]=true end
        for _,edge in ipairs(r[8]) do
            local dir,dest=edge[1],edge[2]
            local id=r[7].."."..dir
            if moves[id] then select(w,id,dir); cards=cards+1 else w:command(dir) end
            assert(w.env.HERE==w.env[dest],r[1]..": cannot follow "..dir.." to "..dest)
            w:command(assert(reverse[dir],dir))
            assert(w.env.HERE==from,r[1]..": no return from "..dest)
            exits=exits+1
        end
        rooms=rooms+1; objects=objects+1; cards=cards+1
    end
    local w=reenter(region)
    local root=w.env.HERE
    for index,target in ipairs(region.stages) do
        local r=at(w,target)
        text(w:command(r[4]),r[6],r[1].." successful staged action")
        assert(w.env[region.flags[index]],r[1].." transition")
        text(w:command(r[4]),"already set",r[1].." repeat")
        if r[1]=="PW_BEND_NOTICE" then
            local repeatOutput=w:command("raise sign")
            text(repeatOutput,"still points to the low route","natural sign alias")
            assert(not repeatOutput:find("mouse waves",1,true),"the one-time celebration replayed")
        end
        local route=region.rooms[target*2]
        for j=#route,1,-1 do w:command(assert(reverse[route[j]])) end
        assert(w.env.HERE==root,r[1].." cannot return")
        actions=actions+1
    end
    local fresh=reenter(region)
    local finalFlag=region.flags[#region.stages]
    assert(not fresh.env[finalFlag],"a fresh engine retained another game's progress")
    if regionIndex == 1 then
        local path=os.tmpname()
        assert(w.env.SAVE(path),"could not save the completed district")
        local ok=fresh.env.RESTORE(path)
        os.remove(path)
        assert(ok and fresh.env[finalFlag] and fresh.env.HERE==root,"the district did not survive reload")
        local r=at(fresh,region.stages[#region.stages])
        text(fresh:command(r[4]),"already set",r[1].." replay after restore")
    end
end
assert(rooms==objects and rooms>=58)
print(module..": "..rooms.." new rooms reached; "..objects.." fixtures inspected and interacted with; "..actions.." staged actions; "..exits.." round-trip exits; "..cards.." authored cards executed")
