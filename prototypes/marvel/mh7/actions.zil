<SYNTAX ASK OBJECT (FIND ACTORBIT) (IN-ROOM) ABOUT OBJECT = V-MH7-ASK>
<SYNTAX SHOW OBJECT (HELD HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-MH7-SHOW>

<GLOBAL MH7-CELL-SEEN <>>
<GLOBAL MH7-TELEGRAM-READ <>>
<GLOBAL MH7-FAKE-CONFIRMED <>>
<GLOBAL MH7-TRACKS-SEEN <>>
<GLOBAL MH7-FOUND-LEAD <>>

<ROUTINE GO ()
 <SETG HERE ,MH7-LODGE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "The Last Resort: The Phantom Jamboree" CR CR
       "On the flight into Idaho, the West Coast Avengers agreed on one thing: no meetings until Monday." CR CR
       "You are Hawkeye. Mockingbird, Tigra and Wonder Man haven't even collected their keys, and Rick Jones already has you by the elbow. Jim Rhodes came up ahead of you to visit a scout jamboree as Iron Man. He checked in. Now nobody can find him." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-MH7-ASK ()
 <TELL "That gets you a puzzled look." CR>>

<ROUTINE V-MH7-SHOW ()
 <TELL "You show " THE ,PRSO ". There is nothing familiar about it to " THE ,PRSI "." CR>>

<ROUTINE MH7-RICK-F ()
 <COND (<AND <VERB? MH7-SHOW GIVE> <EQUAL? ,PRSI ,MH7-RICK>>
        <COND (<EQUAL? ,PRSO ,MH7-TELEGRAM>
               <MH7-VERIFY-TELEGRAM>)
              (<EQUAL? ,PRSO ,MH7-CELL>
               <SETG MH7-CELL-SEEN T>
               <TELL "Rick turns the gold contact toward the window without taking the cell from you. 'That's for the armor. Jim wouldn't drop it for nothing.'" CR>)
              (T <TELL "Rick takes a look, but keeps his hands in his pockets. 'Can you show me something that puts them in the woods?'" CR>)>)
       (<VERB? MH7-ASK TELL HELLO>
        <SETG P-CONT <>>
        <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,PRSI ,MH7-TELEGRAM>
               <COND (<HELD? ,MH7-TELEGRAM> <MH7-VERIFY-TELEGRAM>)
                     (T <TELL "'The scouts kept papers with their gear. Bring me anything that tells them to move camp.'" CR>)>)
              (<EQUAL? ,PRSI ,MH7-SCOUTS>
               <TELL "'They left gear in the tents. If a troop leaves for a hike, it takes water. Go through the camp, not the souvenir shops.'" CR>)
              (T <TELL "'Jim's key went off the hook yesterday. His bed's still made. The scouts are missing too.' He points toward the road north. 'The ranger can get you to camp.'" CR>)>)
       (<VERB? EXAMINE>
        <TELL "Rick has shoved both hands in his jacket pockets so you can't see how tightly he's holding them." CR>)>>

<ROUTINE MH7-VERIFY-TELEGRAM ()
 <SETG MH7-TELEGRAM-READ T>
 <SETG MH7-FAKE-CONFIRMED T>
 <TELL "Rick reads the return line twice. 'Our office doesn't issue orders from a forest service cut. This isn't a headquarters wire.' He hands it back. 'Find where those boys actually went.'" CR>>

<ROUTINE MH7-KEY-RACK-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <TELL "Rental brass, numbered with black paint. The slot for Rhodes is empty; a small card behind it marks a check-in yesterday morning." CR>)
       (<VERB? TAKE PULL>
        <TELL "Someone has taken enough keys already. Leave the rest for the team." CR>)>>

<ROUTINE MH7-BAG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "It is Rhodes's ordinary canvas bag, still cinched for travel. Whatever took his attention away from the lodge took it before he unpacked." CR>)
       (<OR <VERB? OPEN SEARCH> <AND <VERB? LOOK-INSIDE> <NOT <FSET? ,MH7-TRAVEL-BAG ,OPENBIT>>>>
        <FSET ,MH7-TRAVEL-BAG ,OPENBIT>
        <TELL "The bag holds a change of clothes packed around a paperback. Nothing looks as though he came back in a hurry." CR>)
       (<VERB? TAKE>
        <TELL "You leave the bag where Rhodes will look for it when he gets back." CR>)>>

<ROUTINE MH7-BED-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <TELL "Tight corners on the sheets, and an unopened mint on the pillow. Jim spent the night somewhere else." CR>)
       (<VERB? MOVE RUB>
        <TELL "You put one hand on the smooth cover. Not even a crease from somebody sitting down to take off a boot." CR>)>>

<ROUTINE MH7-PITCHER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "The paper over the lip is still dry and unbroken. The room has been prepared but not used." CR>)
       (<VERB? DRINK DRINK-FROM TAKE OPEN>
        <TELL "You leave the seal intact. It tells you something about who has been in the room." CR>)>>

<ROUTINE MH7-RANGER-F ()
 <COND (<AND <VERB? MH7-SHOW GIVE> <EQUAL? ,PRSI ,MH7-RANGER>>
        <COND (<EQUAL? ,PRSO ,MH7-TELEGRAM>
               <SETG MH7-TELEGRAM-READ T>
               <SETG MH7-FAKE-CONFIRMED T>
               <TELL "She angles the telegram beside the ledger. 'Wrong return address. That's the old service cut, not the scout office. Nobody brought those children out past this desk.'" CR>)
              (T <TELL "She doesn't take it. 'Keep anything you picked up at the campsite together, in case we need to check where it came from.'" CR>)>)
       (<VERB? MH7-ASK TELL HELLO>
        <SETG P-CONT <>>
        <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,PRSI ,MH7-IRON-MAN>
               <TELL "'I didn't see Iron Man come back this way. The ground past the clearing is still soft from yesterday's rain.'" CR>)
              (<EQUAL? ,PRSI ,MH7-TELEGRAM>
               <COND (<HELD? ,MH7-TELEGRAM>
                      <PERFORM ,V?MH7-SHOW ,MH7-TELEGRAM ,MH7-RANGER> <RTRUE>)
                     (T <TELL "'Bring me the paper and I'll check where it came from.'" CR>)>)
              (T <TELL "'No scout party has checked out since the rain. The main trail is north. If you're looking for where they went, try the old service cut beyond camp.'" CR>)>)
       (<VERB? EXAMINE>
        <TELL "The ranger has gone through the sign-out pages far enough to leave a thumbprint on the last blank line." CR>)>>

<ROUTINE MH7-REGISTER-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <TELL "The scouts signed in on the old route sheet. There is no matching sign-out. An ink note beside the ruled margin marks the disused service cut beyond the clearing." CR>)
       (<VERB? TAKE>
        <TELL "The sheet has to stay here, where the next check-out can be recorded." CR>)>>

<ROUTINE MH7-CAMP-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A camp made for a crowd, without a single voice in it. ">
        <COND (<IN? ,MH7-MUG ,HERE>
               <TELL "A tipped mug lies close to a cold firepit.">)
              (T <TELL "The rim of a mug has left a pale ring next to the cold firepit.">)>
        <TELL " One corner of the pit has been scraped down to bare dirt. The tents are east, the ranger station south, and a narrow path runs north to the trail bend." CR>)>>

<ROUTINE MH7-IRON-MAN-F ()
 <COND (<VERB? EXAMINE FIND>
        <TELL "Jim isn't here. At the lodge he left his luggage but didn't touch his bed." CR>)>>

<ROUTINE MH7-SCOUTS-F ()
 <COND (<VERB? EXAMINE FIND>
        <TELL "The campers are missing. The ranger's route ledger records where the troop went in, but not where it came out." CR>)>>

<ROUTINE MH7-MUG-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "A dry ring clings to one side of the mug. It was dropped with something still in it. You leave the residue alone and look at what else is out of place." CR>)
       (<VERB? DRINK DRINK-FROM TASTE SMELL>
        <TELL "You keep the mug away from your face. Whatever was in it can stay there." CR>)
       (<VERB? PUT PUT-ON>
        <COND (<EQUAL? ,PRSI ,MH7-MUG>
               <TELL "You don't mix anything else with what's left in the mug." CR>)>)>>

<ROUTINE MH7-FIREPIT-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,MH7-CELL ,INVISIBLE>
               <TELL "A small rectangular gap interrupts the sweep of the ash. Something hard catches the light at its edge." CR>)
              (<IN? ,MH7-CELL ,HERE>
               <TELL "The uncovered cell is beside the ash, clean on one corner." CR>)
              (T <TELL "The patch of displaced ash still shows where the cell came down." CR>)>)
       (<VERB? SEARCH LOOK-UNDER LOOK-INSIDE>
        <COND (<FSET? ,MH7-CELL ,INVISIBLE>
               <FCLEAR ,MH7-CELL ,INVISIBLE>
               <TELL "You part the cold ash with two fingers. A power cell rolls out and stops with its gold contact upright." CR>)
              (<IN? ,MH7-CELL ,HERE>
               <TELL "The cell remains where you uncovered it." CR>)
              (T <TELL "No second object is hidden in the ash." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MH7-FIREPIT>>
        <TELL "Better not lay anything in the ash until you've finished searching it." CR>)>>

<ROUTINE MH7-CELL-F ()
 <COND (<VERB? EXAMINE READ>
        <SETG MH7-CELL-SEEN T>
        <TELL "A broad armored contact, gold at its edges. You recognize it: a spare from Rhodes's suit. It's charged and intact. He had no reason to throw it away." CR>)
       (<AND <VERB? TAKE> <NOT <HELD? ,MH7-CELL>>>
        <COND (<EQUAL? <ITAKE> T>
               <SETG MH7-CELL-SEEN T>
               <TELL "Taken. The gold contact is unmistakable: it came from Rhodes's armor." CR>)>
        <RTRUE>)>>

<ROUTINE MH7-TENT-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE OPEN LOOK-UNDER>
        <TELL "Bedrolls, spare socks and full bottles. This isn't packed for departure. If the scouts planned an outing, the instructions might still be in the satchel beneath the flap." CR>)
       (<VERB? LISTEN>
        <TELL "The loose canvas taps its pole once. Nobody inside answers it." CR>)>>

<ROUTINE MH7-SATCHEL-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,MH7-SATCHEL ,OPENBIT>
               <TELL "The buckles are hanging open. The satchel lies flat under the flap." CR>)
              (T <TELL "It's a mail satchel with two buckles, both still fastened. It can be opened without pulling the tent down." CR>)>)
       (<OR <VERB? SEARCH> <AND <VERB? LOOK-INSIDE> <NOT <FSET? ,MH7-SATCHEL ,OPENBIT>>>>
        <COND (<FSET? ,MH7-SATCHEL ,OPENBIT> <RFALSE>)
              (T <TELL "Undo the buckles and open the satchel first." CR>)>)
       (<VERB? TAKE>
        <TELL "Keep whatever is inside; the scouts will recognize where they left the bag." CR>)>>

<ROUTINE MH7-TELEGRAM-F ()
 <COND (<VERB? EXAMINE READ>
        <SETG MH7-TELEGRAM-READ T>
        <TELL "It orders the troop to report two days early, supposedly on headquarters authority. The return line directs replies to the service cut beyond the jamboree, not to an office. That is at least worth comparing with the trail." CR>)
       (<VERB? RUB LOOK-BEHIND>
        <TELL "The bottom edge has been refolded enough times to hide the place in the sender line." CR>)>>

<ROUTINE MH7-PRINTS-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <SETG MH7-TRACKS-SEEN T>
        <TELL "The ordinary shoe prints mill in both directions. One set of square heel strikes crosses them without turning: hard edges, set deep in wet ground. They run north. You can follow the tracks once you have a reason to think these are Rhodes's." CR>)
       (<VERB? FOLLOW>
        <MH7-TAKE-LEAD> <RTRUE>)
       (<VERB? RUB TAKE>
        <TELL "Don't smear a heel mark. It is much easier to read in one piece." CR>)>>

<ROUTINE MH7-ROPE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The rope marks an old access path. It is low enough to step over; it isn't what is stopping you from going north." CR>)
       (<VERB? THROUGH LEAP WALK>
        <MH7-TAKE-LEAD> <RTRUE>)
       (<VERB? MOVE TAKE>
        <TELL "Leave the marker in place for the ranger. Anybody who follows you will need it." CR>)>>

<ROUTINE MH7-TAKE-LEAD ()
 <COND (<NOT ,MH7-TRACKS-SEEN>
        <TELL "Two trails cross here. Before committing to either of them, examine the boot prints in the wash." CR>)
       (<NOT <OR ,MH7-CELL-SEEN ,MH7-TELEGRAM-READ>>
        <TELL "The hard heel marks are worth following, but they alone don't connect the path to Jim or the scouts. Check the disturbed ashes in the clearing or the satchel in the tents." CR>)
       (T <SETG MH7-FOUND-LEAD T>
          <COND (,MH7-CELL-SEEN
                 <TELL "The contact and the square heel marks belong to one suit. Jim left you something you could recognize before whoever took him got him into the trees." CR>)
                (,MH7-FAKE-CONFIRMED
                 <TELL "The return line is false, but the destination isn't. The unsigned route matches the distinct heel marks past the rope." CR>)
                (T
                 <TELL "The place named on the wire and the tracks point in the same direction. Whatever brought them to the jamboree sent them out by the service cut." CR>)>
          <TELL "You call back down the path to the others, then step over the rope. The search goes north from here." CR CR
                "END OF PROTOTYPE: THE SERVICE CUT" CR>
          <FINISH>)>
 <RFALSE>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <COND (.ASK?
        <COND (,MH7-FOUND-LEAD <TELL "You have a lead: the service cut north of the jamboree." CR>)
              (T <TELL "Jim Rhodes and the scouts are still missing." CR>)>)>
 <RTRUE>>
