<ROUTINE SUGGEST-ACTIONS ()
 <EBB-SIDE-CHOICES>
 <EBB-CONNECTING-ROUTES>
 <EBB-KEEPSAKE-CHOICES>
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "causeway.listen" "Stop and listen to the footsteps" "listen" ,CHOICE-INTERACT 60>
   <CHOICE "causeway.1" "Enter the tide-house" "north" ,CHOICE-INVESTIGATE 99>
   <COND (<IN? ,EKIT ,CAUSEWAY> <CHOICE "causeway.kit" "Speak to Kit" "examine younger kit" ,CHOICE-INTERACT 90>)>)
  (<EQUAL? ,HERE ,HALL>
   <COND (<IN? ,EKIT ,HALL> <CHOICE "hall.1" "Speak to Kit" "examine younger kit" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "hall.bench" "Sit for a moment on the waiting bench" "sit on bench" ,CHOICE-INTERACT 90>
   <CHOICE "hall.2" "Look in the kitchen" "west" ,CHOICE-INVESTIGATE 98>
   <CHOICE "hall.3" "Check the tally office" "east" ,CHOICE-INVESTIGATE 97>
   <CHOICE "hall.4" "Climb the stairs" "north" ,CHOICE-INVESTIGATE 96>
   <CHOICE "hall.5" "Step back out onto the causeway" "south" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "kitchen.1" "Look at Kit's mug" "examine child mug" ,CHOICE-INVESTIGATE 99>
   <CHOICE "kitchen.mug-knock" "Tap the mug with a finger" "knock on mug" ,CHOICE-INTERACT 60>
   <CHOICE "kitchen.range" "Open the cold iron range" "open iron range" ,CHOICE-INTERACT 90>
   <CHOICE "kitchen.2" "Return to the hall" "east" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "office.1" "Read the tally" "read old sheet" ,CHOICE-INVESTIGATE 99>
   <CHOICE "office.touch" "Run a finger along the struck-out line" "touch old sheet" ,CHOICE-INTERACT 90>
   <CHOICE "office.2" "Return to the hall" "west" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "stairs.1" "Read the signal instructions" "read signal plate" ,CHOICE-INVESTIGATE 99>
   <CHOICE "stairs.water" "Touch the water creeping up the wall" "touch water" ,CHOICE-INTERACT 90>
   <CHOICE "stairs.2" "Go up to the lantern" "up" ,CHOICE-INVESTIGATE 98>
   <CHOICE "stairs.3" "Back to the hall" "south" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,LANTERN>
   <CHOICE "lantern.listen" "Put an ear to the warm glass" "listen to lens" ,CHOICE-INTERACT 60>
   <CHOICE "lantern.1" "Inspect the lens" "examine lens" ,CHOICE-INVESTIGATE 99>
   <COND (<NOT <FSET? ,ESHUT ,OPENBIT>> <CHOICE "lantern.2" "Open the seaward shutter" "open seaward shutter" ,CHOICE-INVESTIGATE 98>)>
   <COND (<NOT ,LENS-READY> <CHOICE "lantern.3" "Try a place on the lens" "spin signal lens" ,CHOICE-INVESTIGATE 97>)>
   <CHOICE "lantern.4" "Step out to the gallery" "east" ,CHOICE-INVESTIGATE 96>
   <CHOICE "lantern.5" "Go back down" "down" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "gallery.1" "Inspect the bell" "examine bell" ,CHOICE-INVESTIGATE 99>
   <COND (,LENS-READY <CHOICE "gallery.2" "Call the shore as witnesses" "ring witness bell" ,CHOICE-INVESTIGATE 98>)>
   <COND (,LENS-READY <CHOICE "gallery.brake-listen" "Listen to the brake before deciding" "listen to brake" ,CHOICE-INTERACT 60>)>
   <COND (,LENS-READY <CHOICE "gallery.3" "Pull the brake for a private vigil" "pull clapper brake" ,CHOICE-INVESTIGATE 97>)>
   <COND (<IN? ,EKIT ,GALLERY> <CHOICE "gallery.kit" "Speak to Kit before deciding" "examine younger kit" ,CHOICE-INTERACT 99>)>
   <COND (<NOT ,LENS-READY> <CHOICE "gallery.listen" "Listen to the bell in the wind" "listen to witness bell" ,CHOICE-INTERACT 90>)>
   <CHOICE "gallery.4" "Return to the lantern" "west" ,CHOICE-INVESTIGATE 96>)
 >>

;"Additional choices for open routes and for the objects on them."
<ROUTINE EBB-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "ebb.annex.slip" "Explore Slipway Steps" "west" ,CHOICE-INVESTIGATE 76>
   <CHOICE "ebb.annex.fare" "Explore Ferry Footbridge" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,HALL>
   <CHOICE "ebb.annex.keep" "Explore Keeper's Half Landing" "northwest" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "ebb.annex.aid" "Explore Dry Crock" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "ebb.annex.wire" "Explore Message Arch" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "ebb.annex.pump" "Explore Sump Steps" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "ebb.annex.witness" "Explore Low Witness Rail" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,EBB-SLIP-1>
   <CHOICE "ebb.slip.1.examine" "Inspect the launch drum" "examine launch drum" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.1.act" "Push the launch drum" "push launch drum" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.1.west" "Go west to Brake Canopy" "west" ,CHOICE-RETURN 85>
   <COND (,EBB-SLIP-8-USED
   <CHOICE "ebb.slip.1.south" "Go south to Launch Boundary" "south" ,CHOICE-RETURN 85> )>
   <CHOICE "ebb.slip.1.east" "Go east to Drowned Causeway" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-2>
   <CHOICE "ebb.slip.2.examine" "Inspect the launch pawl" "examine launch pawl" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.2.act" "Pull the launch pawl" "pull launch pawl" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.2.east" "Go east to Slipway Steps" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.2.west" "Go west to Rescue Shed" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-3>
   <CHOICE "ebb.slip.3.examine" "Inspect the cork float" "examine cork float" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.3.act" "Search the cork float" "search cork float" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.3.east" "Go east to Brake Canopy" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.3.south" "Go south to Tally Post" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-4>
   <CHOICE "ebb.slip.4.examine" "Inspect the white peg" "examine white peg" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.4.act" "Feel the white peg" "touch white peg" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.4.north" "Go north to Rescue Shed" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.4.east" "Go east to Life-line Arch" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-5>
   <CHOICE "ebb.slip.5.examine" "Inspect the spliced hawser" "examine spliced hawser" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.5.act" "Pull the spliced hawser" "pull spliced hawser" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.5.west" "Go west to Tally Post" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.5.east" "Go east to Boathook Loft" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-6>
   <CHOICE "ebb.slip.6.examine" "Inspect the hinged boathook" "examine hinged boathook" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.6.act" "Open the hinged boathook" "open hinged boathook" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.6.west" "Go west to Life-line Arch" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.6.up" "Go up to Wet Chain Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-7>
   <CHOICE "ebb.slip.7.examine" "Inspect the dripping chain" "examine dripping chain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.7.act" "Listen to the dripping chain" "listen to dripping chain" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.7.down" "Go down to Boathook Loft" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.7.north" "Go north to Launch Boundary" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-8>
   <CHOICE "ebb.slip.8.examine" "Inspect the sliding grille" "examine sliding grille" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.8.act" "Push the sliding grille" "push sliding grille" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.8.south" "Go south to Wet Chain Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.8.west" "Go west to Return Steps" "west" ,CHOICE-RETURN 85>
   <COND (,EBB-SLIP-8-USED
   <CHOICE "ebb.slip.8.north" "Go north to Slipway Steps" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-SLIP-9>
   <CHOICE "ebb.slip.9.examine" "Inspect the soaked button" "examine soaked button" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.9.act" "Feel the soaked button" "touch soaked button" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.9.east" "Go east to Launch Boundary" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-1>
   <CHOICE "ebb.fare.1.examine" "Inspect the fare skirting" "examine fare skirting" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.1.act" "Search the fare skirting" "search fare skirting" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.1.east" "Go east to Ticket Booth" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.1.west" "Go west to Drowned Causeway" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-2>
   <CHOICE "ebb.fare.2.examine" "Inspect the horn punch" "examine horn punch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.2.act" "Press the horn punch" "press horn punch" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.2.west" "Go west to Ferry Footbridge" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.2.up" "Go up to Queue Shelter" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.2.east" "Go east to Landing Beam" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-3>
   <CHOICE "ebb.fare.3.examine" "Inspect the wicker screen" "examine wicker screen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.3.act" "Listen to the wicker screen" "listen to wicker screen" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.3.down" "Go down to Ticket Booth" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-4>
   <CHOICE "ebb.fare.4.examine" "Inspect the lead tallyhook" "examine lead tallyhook" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.4.act" "Search the lead tallyhook" "search lead tallyhook" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.4.west" "Go west to Ticket Booth" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.4.down" "Go down to School Ferry Mooring" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.4.north" "Go north to Shore Run" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-5>
   <CHOICE "ebb.fare.5.examine" "Inspect the short chain" "examine short chain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.5.act" "Pull the short chain" "pull short chain" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.5.up" "Go up to Landing Beam" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.5.east" "Go east to Keeper's Turnstile" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-6>
   <CHOICE "ebb.fare.6.examine" "Inspect the wooden counter" "examine wooden counter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.6.act" "Turn the wooden counter" "turn wooden counter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.6.west" "Go west to School Ferry Mooring" "west" ,CHOICE-RETURN 85>
   <COND (,EBB-FARE-4-USED
   <CHOICE "ebb.fare.6.north" "Go north to Ledge at Low Water" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-FARE-7>
   <CHOICE "ebb.fare.7.examine" "Inspect the chalk arrows" "examine chalk arrows" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.7.act" "Rub the chalk arrows" "rub chalk arrows" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.7.south" "Go south to Landing Beam" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.7.east" "Go east to Ferry Eaves" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-8>
   <CHOICE "ebb.fare.8.examine" "Inspect the pewter raincup" "examine pewter raincup" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.8.act" "Tap the pewter raincup and listen" "knock on pewter raincup" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.8.west" "Go west to Shore Run" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.8.down" "Go down to Ledge at Low Water" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-9>
   <CHOICE "ebb.fare.9.examine" "Inspect the fare stub" "examine fare stub" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.9.act" "Pull the fare stub" "pull fare stub" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.9.up" "Go up to Ferry Eaves" "up" ,CHOICE-RETURN 85>
   <COND (,EBB-FARE-4-USED
   <CHOICE "ebb.fare.9.south" "Go south to Keeper's Turnstile" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-KEEP-1>
   <CHOICE "ebb.keep.1.examine" "Inspect the bleached pegrail" "examine bleached pegrail" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.1.act" "Feel the bleached pegrail" "touch bleached pegrail" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.1.nw" "Go northwest to Evening Room" "northwest" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.1.se" "Go southeast to Waiting Hall" "southeast" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-2>
   <CHOICE "ebb.keep.2.examine" "Inspect the stone warmer" "examine stone warmer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.2.act" "Open the stone warmer" "open stone warmer" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.2.se" "Go southeast to Keeper's Half Landing" "southeast" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.2.north" "Go north to Mending Niche" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.2.west" "Go west to Common Bed" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-3>
   <CHOICE "ebb.keep.3.examine" "Inspect the mending shuttle" "examine mending shuttle" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.3.act" "Pull the mending shuttle" "pull mending shuttle" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.3.south" "Go south to Evening Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.3.ne" "Go northeast to Boot Room" "northeast" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.3.nw" "Go northwest to Box Room" "northwest" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-4>
   <CHOICE "ebb.keep.4.examine" "Inspect the folded quilt" "examine folded quilt" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.4.act" "Unfold the folded quilt" "unfold folded quilt" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.4.east" "Go east to Evening Room" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.4.up" "Go up to Round Window Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-5>
   <CHOICE "ebb.keep.5.examine" "Inspect the round hasp" "examine round hasp" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.5.act" "Open the round hasp" "open round hasp" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.5.down" "Go down to Common Bed" "down" ,CHOICE-RETURN 85>
   <COND (,EBB-KEEP-8-USED
   <CHOICE "ebb.keep.5.north" "Go north to Keeper's Desk" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-KEEP-6>
   <CHOICE "ebb.keep.6.examine" "Inspect the sole clamp" "examine sole clamp" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.6.act" "Turn the sole clamp" "turn sole clamp" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.6.sw" "Go southwest to Mending Niche" "southwest" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-7>
   <CHOICE "ebb.keep.7.examine" "Inspect the return trunk" "examine return trunk" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.7.act" "Open the return trunk" "open return trunk" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.7.se" "Go southeast to Mending Niche" "southeast" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.7.up" "Go up to Narrow Fire Stair" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-8>
   <CHOICE "ebb.keep.8.examine" "Inspect the feather damper" "examine feather damper" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.8.act" "Pull the feather damper" "pull feather damper" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.8.down" "Go down to Box Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.8.west" "Go west to Keeper's Desk" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-9>
   <CHOICE "ebb.keep.9.examine" "Inspect the enameled nameplate" "examine enameled nameplate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.9.act" "Rub the enameled nameplate" "rub enameled nameplate" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.9.east" "Go east to Narrow Fire Stair" "east" ,CHOICE-RETURN 85>
   <COND (,EBB-KEEP-8-USED
   <CHOICE "ebb.keep.9.south" "Go south to Round Window Room" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-1>
   <CHOICE "ebb.aid.1.examine" "Inspect the stoneware jar" "examine stoneware jar" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.1.act" "Open the stoneware jar" "open stoneware jar" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.1.west" "Go west to Water Shelf" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.1.south" "Go south to Salt Store" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.1.east" "Go east to Cold Kitchen" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-2>
   <CHOICE "ebb.aid.2.examine" "Inspect the graduated dipper" "examine graduated dipper" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.2.act" "Search the graduated dipper" "search graduated dipper" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.2.east" "Go east to Dry Crock" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.2.north" "Go north to Towel Niche" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-3>
   <CHOICE "ebb.aid.3.examine" "Inspect the rock salt box" "examine rock salt box" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.3.act" "Open the rock salt box" "open rock salt box" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.3.north" "Go north to Dry Crock" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.3.south" "Go south to Medicine Recess" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-4>
   <CHOICE "ebb.aid.4.examine" "Inspect the hemmed towel" "examine hemmed towel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.4.act" "Pull the hemmed towel" "pull hemmed towel" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.4.south" "Go south to Water Shelf" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.4.west" "Go west to Tissue Cupboard" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.4.up" "Go up to Bread Bench" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-5>
   <CHOICE "ebb.aid.5.examine" "Inspect the brown wrapping" "examine brown wrapping" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.5.act" "Unfold the brown wrapping" "unfold brown wrapping" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.5.east" "Go east to Towel Niche" "east" ,CHOICE-RETURN 85>
   <COND (,EBB-AID-8-USED
   <CHOICE "ebb.aid.5.south" "Go south to Aid Washroom" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-6>
   <CHOICE "ebb.aid.6.examine" "Inspect the notched board" "examine notched board" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.6.act" "Feel the notched board" "touch notched board" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.6.down" "Go down to Towel Niche" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-7>
   <CHOICE "ebb.aid.7.examine" "Inspect the clinking vial" "examine clinking vial" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.7.act" "Listen to the clinking vial" "listen to clinking vial" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.7.north" "Go north to Salt Store" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.7.west" "Go west to Aid Washroom" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-8>
   <CHOICE "ebb.aid.8.examine" "Inspect the lifting basin" "examine lifting basin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.8.act" "Push the lifting basin" "push lifting basin" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.8.east" "Go east to Medicine Recess" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.8.down" "Go down to Cupboard of Loans" "down" ,CHOICE-RETURN 85>
   <COND (,EBB-AID-8-USED
   <CHOICE "ebb.aid.8.north" "Go north to Tissue Cupboard" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-9>
   <CHOICE "ebb.aid.9.examine" "Inspect the tin canteen" "examine tin canteen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.9.act" "Search the tin canteen" "search tin canteen" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.9.up" "Go up to Aid Washroom" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-1>
   <CHOICE "ebb.wire.1.examine" "Inspect the tin mouthpiece" "examine tin mouthpiece" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.1.act" "Listen to the tin mouthpiece" "listen to tin mouthpiece" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.1.east" "Go east to Paper Dry Rack" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.1.west" "Go west to Tally Office" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-2>
   <CHOICE "ebb.wire.2.examine" "Inspect the drying rack" "examine drying rack" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.2.act" "Pull the drying rack" "pull drying rack" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.2.west" "Go west to Message Arch" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.2.east" "Go east to Wire Splice" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-3>
   <CHOICE "ebb.wire.3.examine" "Inspect the porcelain bobbin" "examine porcelain bobbin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.3.act" "Turn the porcelain bobbin" "turn porcelain bobbin" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.3.west" "Go west to Paper Dry Rack" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.3.down" "Go down to Wire Bench" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.3.east" "Go east to Apprentice's Step" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-4>
   <CHOICE "ebb.wire.4.examine" "Inspect the spring relay" "examine spring relay" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.4.act" "Wind the spring relay" "wind spring relay" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.4.up" "Go up to Wire Splice" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.4.north" "Go north to Copper Desk" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-5>
   <CHOICE "ebb.wire.5.examine" "Inspect the copper negative" "examine copper negative" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.5.act" "Turn the copper negative" "turn copper negative" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.5.south" "Go south to Wire Bench" "south" ,CHOICE-RETURN 85>
   <COND (,EBB-WIRE-4-USED
   <CHOICE "ebb.wire.5.east" "Go east to Repeater's Walk" "east" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WIRE-6>
   <CHOICE "ebb.wire.6.examine" "Inspect the ear trumpet" "examine ear trumpet" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.6.act" "Listen to the ear trumpet" "listen to ear trumpet" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.6.west" "Go west to Wire Splice" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.6.south" "Go south to Cable Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.6.up" "Go up to Repeater's Walk" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-7>
   <CHOICE "ebb.wire.7.examine" "Inspect the shale fuse" "examine shale fuse" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.7.act" "Feel the shale fuse" "touch shale fuse" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.7.north" "Go north to Apprentice's Step" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-8>
   <CHOICE "ebb.wire.8.examine" "Inspect the wax receiver" "examine wax receiver" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.8.act" "Wind the wax receiver" "wind wax receiver" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.8.down" "Go down to Apprentice's Step" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.8.north" "Go north to Signal Return" "north" ,CHOICE-RETURN 85>
   <COND (,EBB-WIRE-4-USED
   <CHOICE "ebb.wire.8.west" "Go west to Copper Desk" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WIRE-9>
   <CHOICE "ebb.wire.9.examine" "Inspect the outgoing clipboard" "examine outgoing clipboard" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.9.act" "Open the outgoing clipboard" "open outgoing clipboard" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.9.south" "Go south to Repeater's Walk" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-1>
   <CHOICE "ebb.pump.1.examine" "Inspect the sump chain" "examine sump chain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.1.act" "Pull the sump chain" "pull sump chain" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.1.down" "Go down to Pump Foot" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.1.west" "Go west to Lantern Landing" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-2>
   <CHOICE "ebb.pump.2.examine" "Inspect the lift valve" "examine lift valve" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.2.act" "Open the lift valve" "open lift valve" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.2.up" "Go up to Sump Steps" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.2.east" "Go east to Gauge Hall" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-3>
   <CHOICE "ebb.pump.3.examine" "Inspect the painted gauge" "examine painted gauge" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.3.act" "Rub the painted gauge" "rub painted gauge" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.3.west" "Go west to Pump Foot" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.3.down" "Go down to Underfloor Turn" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-4>
   <CHOICE "ebb.pump.4.examine" "Inspect the bent spanner" "examine bent spanner" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.4.act" "Pull the bent spanner" "pull bent spanner" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.4.up" "Go up to Gauge Hall" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.4.north" "Go north to Float Chamber" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-5>
   <CHOICE "ebb.pump.5.examine" "Inspect the cedar float" "examine cedar float" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.5.act" "Push the cedar float" "push cedar float" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.5.south" "Go south to Underfloor Turn" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.5.east" "Go east to Wall Aperture" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.5.west" "Go west to Drain Slot" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-6>
   <CHOICE "ebb.pump.6.examine" "Inspect the wall blind" "examine wall blind" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.6.act" "Pull the wall blind" "pull wall blind" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.6.west" "Go west to Float Chamber" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.6.down" "Go down to Underkeep Hatch" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-7>
   <CHOICE "ebb.pump.7.examine" "Inspect the rustling mesh" "examine rustling mesh" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.7.act" "Search the rustling mesh" "search rustling mesh" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.7.east" "Go east to Float Chamber" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.7.north" "Go north to Dry Valve Porch" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-8>
   <CHOICE "ebb.pump.8.examine" "Inspect the long telltale" "examine long telltale" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.8.act" "Feel the long telltale" "touch long telltale" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.8.south" "Go south to Drain Slot" "south" ,CHOICE-RETURN 85>
   <COND (,EBB-PUMP-6-USED
   <CHOICE "ebb.pump.8.east" "Go east to Underkeep Hatch" "east" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-PUMP-9>
   <CHOICE "ebb.pump.9.examine" "Inspect the salt hatch" "examine salt hatch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.9.act" "Open the salt hatch" "open salt hatch" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.9.up" "Go up to Wall Aperture" "up" ,CHOICE-RETURN 85>
   <COND (,EBB-PUMP-6-USED
   <CHOICE "ebb.pump.9.west" "Go west to Dry Valve Porch" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1>
   <CHOICE "ebb.witness.1.examine" "Inspect the rail nick" "examine rail nick" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.1.act" "Feel the rail nick" "touch rail nick" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.1.east" "Go east to Second Landing" "east" ,CHOICE-RETURN 85>
   <COND (,EBB-WITNESS-7-USED
   <CHOICE "ebb.witness.1.ne" "Go northeast to Last Walk" "northeast" ,CHOICE-RETURN 85> )>
   <CHOICE "ebb.witness.1.west" "Go west to Outside Gallery" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-2>
   <CHOICE "ebb.witness.2.examine" "Inspect the rolled list" "examine rolled list" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.2.act" "Unroll the rolled list" "unroll rolled list" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.2.west" "Go west to Low Witness Rail" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.2.up" "Go up to Beam Well" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-3>
   <CHOICE "ebb.witness.3.examine" "Inspect the bone shutter" "examine bone shutter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.3.act" "Open the bone shutter" "open bone shutter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.3.down" "Go down to Second Landing" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.3.north" "Go north to Memorial Recess" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-4>
   <CHOICE "ebb.witness.4.examine" "Inspect the red wool hook" "examine red wool hook" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.4.act" "Pull the red wool hook" "pull red wool hook" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.4.south" "Go south to Beam Well" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.4.down" "Go down to Back of the Listen Wall" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-5>
   <CHOICE "ebb.witness.5.examine" "Inspect the hollow horn" "examine hollow horn" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.5.act" "Listen to the hollow horn" "listen to hollow horn" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.5.up" "Go up to Memorial Recess" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.5.north" "Go north to Watcher Seat" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-6>
   <CHOICE "ebb.witness.6.examine" "Inspect the loose slate" "examine loose slate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.6.act" "Rub the loose slate" "rub loose slate" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.6.south" "Go south to Back of the Listen Wall" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.6.west" "Go west to Listener's Corner" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-7>
   <CHOICE "ebb.witness.7.examine" "Inspect the hinged ear" "examine hinged ear" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.7.act" "Turn the hinged ear" "turn hinged ear" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.7.east" "Go east to Watcher Seat" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.7.up" "Go up to Bell Keeper's Return" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-8>
   <CHOICE "ebb.witness.8.examine" "Inspect the felt rest" "examine felt rest" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.8.act" "Push the felt rest" "push felt rest" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.8.down" "Go down to Listener's Corner" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.8.south" "Go south to Last Walk" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-9>
   <CHOICE "ebb.witness.9.examine" "Inspect the empty peg" "examine empty peg" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.9.act" "Feel the empty peg" "touch empty peg" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.9.north" "Go north to Bell Keeper's Return" "north" ,CHOICE-RETURN 85>
   <COND (,EBB-WITNESS-7-USED
   <CHOICE "ebb.witness.9.sw" "Go southwest to Low Witness Rail" "southwest" ,CHOICE-RETURN 85> )>)
 >>

<ROUTINE EBB-KEEPSAKE-CHOICES ()
 <COND
  (<AND <EQUAL? ,HERE ,EBB-SLIP-9> <IN? ,EBB-SLIP-9-FIX ,HERE>>
   <CHOICE "ebb.keepsake.take" "Take the little button with you" "take soaked button" ,CHOICE-INVESTIGATE 85>)
  (<AND <EQUAL? ,HERE ,EBB-KEEP-9> <HELD? ,EBB-SLIP-9-FIX> ,EBB-KEEP-9-USED <NOT ,EBB-KEEPSAKE-MATCHED>>
   <CHOICE "ebb.keepsake.compare" "Try the button against the plate" "compare soaked button with enameled nameplate" ,CHOICE-INVESTIGATE 94>)
  (<AND <IN? ,EKIT ,HERE> <HELD? ,EBB-SLIP-9-FIX> ,EBB-KEEPSAKE-MATCHED <NOT ,EBB-KEEPSAKE-GIVEN>>
   <CHOICE "ebb.keepsake.offer" "Offer the button back to Kit" "give soaked button to kit" ,CHOICE-INTERACT 73>)>>

<ROUTINE EBB-CONNECTING-ROUTES ()
 <COND  (<AND <EQUAL? ,HERE ,EBB-SLIP-9> ,EBB-SLIP-8-USED>
   <CHOICE "ebb-slip-9.through" "Take the northeast passage to Ferry Eaves" "northeast" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-FARE-8> ,EBB-SLIP-8-USED>
   <CHOICE "ebb-fare-8.through" "Take the southwest passage to Return Steps" "southwest" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-PUMP-7> ,EBB-PUMP-6-USED>
   <CHOICE "ebb-pump-7.through" "Take the up passage to Copper Desk" "up" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-WIRE-5> ,EBB-PUMP-6-USED>
   <CHOICE "ebb-wire-5.through" "Take the down passage to Drain Slot" "down" ,CHOICE-RETURN 84>)
>>
