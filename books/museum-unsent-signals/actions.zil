;"Story actions."

<SYNTAX TILT OBJECT = V-TILT-LENS>
<SYNONYM TILT ADJUST ANGLE>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX SIT ON OBJECT = V-MUSEUM-SIT>
<SYNTAX PRESS OBJECT = V-PUSH>
<SYNTAX PLAY OBJECT = V-MUSEUM-PLAY>
<SYNTAX SHOW OBJECT (HELD HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX LISTEN = V-MUSEUM-LISTEN>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,LENS-READ>
        <SHOW-HINT 1
         "Something in Dead Letters catches the light only at a certain angle."
         "The inspection lens has never been tilted toward the ceiling."
         "Tilt the brass lens to read the scratched instruction on its glass."
         "TILT LENS">)
       (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <SHOW-HINT 2
         "The wooden spool has a private address. It needs to speak."
         "The signal booth has a reading basin for playback."
         "Set the spool into the basin to prepare it."
         "PUT SPOOL IN BASIN">)
       (<NOT ,SIGNAL-HEARD>
        <SHOW-HINT 3
         "Someone's voice is waiting on this tape."
         "The audition stud beside the basin controls playback."
         "Press the stud to hear the recorded message."
         "PRESS STUD">)
       (<ROUTE-ARMED?>
        <SHOW-HINT 4
         "Two sending keys are lit. Neither will send her voice."
         "The return key answers one person. The memorial key shares silence with the room."
         "Press whichever key matches what you believe she intended."
         "PRESS RETURN KEY or PRESS MEMORIAL KEY">)
       (T <TELL "The museum has told you everything it can tonight." CR>)>>

<GLOBAL LENS-READ <>>
<GLOBAL SIGNAL-HEARD <>>
<GLOBAL MUSEUM-END 0>
<GLOBAL MS-MIRA-BENCH <>>

<ROUTINE V-SHOW ()
 <TELL "There is nobody there to look at what you are holding." CR>>

<ROUTINE MUSEUM-PLAQUE-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "The plaque gives the museum's one rule in raised letters: NOTHING HERE WAS EVER SENT. PLEASE LET IT REST. Taped underneath is a strip of paper in the caretaker's handwriting: “The wooden spool in Dead Letters was filed as blank. But someone handled it every day for forty years. Please check it before we switch the relay off.”" CR>)
       (<VERB? RUB>
  <TELL "The raised letters are worn almost flat where visitors have traced them. The caretaker's tape is new and still a little sticky." CR>)
       (<VERB? TAKE MOVE>
  <TELL "The plaque is screwed to the wall, and the caretaker's note is meant for whoever reads it here." CR>)>>

<ROUTINE TICKET-COUNTER-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "A worn wooden counter with an old brass till. The top ticket on the stack is stamped LAST NIGHT, and the ink is still wet enough to smudge. Nobody else is coming to buy one. Tomorrow the counter will be bare; tonight you still have a choice about what the last shift leaves behind." CR>)
       (<VERB? RUB>
  <TELL "You run your hand along the counter. The varnish is worn pale in two places, where the caretaker leaned on it every evening." CR>)
       (<VERB? TAKE>
  <TELL "You take one ticket, then put it back. It has a seat number but no date. For tonight, that seems exactly right." CR>)
       (<VERB? SMELL>
  <TELL "Fresh stamp ink and old varnish." CR>)
       (<VERB? KNOCK>
  <TELL "Your knock echoes into the empty museum. Nothing answers, except the relay's hum, which seems to hold its breath for a moment." CR>)>>

<ROUTINE GLASS-CASES-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,GLASS-CASES>>
  <TELL "The cases are locked, and the empty one is waiting for a decision, not a spool. Whatever happens to the " D ,PRSO " tonight happens in the signal booth." CR>)
       (<EQUAL? ,PRSI ,GLASS-CASES> <RFALSE>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
  <TELL "Each case holds one unsent message with a small card. A wax cylinder: an apology, recorded twice. A phone tape: a proposal, never played. Near the floor, a dozen recordings that begin “Never mind.” One case stands empty, and its card says only BLANK: that's where the wooden spool came from." CR>)
       (<VERB? OPEN>
  <TELL "The cases are locked, and the keys went home with the caretaker. Only the spool marked for review is out." CR>)
       (<VERB? RUB>
  <TELL "The glass is cool. Faint smudges show where visitors pressed their fingertips, as if trying to reach the messages inside." CR>)
       (<VERB? KNOCK>
  <TELL "Tap, tap. The glass rings softly, and the whole row of cases hums back at you." CR>)
       (<VERB? LISTEN>
  <TELL "Nothing. Every message in here is waiting to be played, and none of them will be." CR>)
       (<VERB? ATTACK KICK>
  <TELL "Breaking glass in a room full of other people's unsaid words seems like the worst possible way to say anything." CR>)>>

<ROUTINE RELAY-F ()
 <COND (<VERB? EXAMINE>
  <COND (<EQUAL? ,HERE ,SIGNAL-BOOTH> <TELL "This booth is the heart of the relay. Its cables run under the desk and away through the walls to every speaker under the dome. Tomorrow morning someone will switch it off." CR>)
        (T <TELL "You can't see the relay from here, only hear it: a low, steady hum coming through the walls from the signal booth." CR>)>)
       (<VERB? LISTEN>
  <TELL "The hum rises and falls very slightly, like slow breathing. After forty years it is the most familiar sound in the building." CR>)>>

<ROUTINE LOBBY-F ()
 <COND (<VERB? OPEN UNLOCK>
  <TELL "The front door is locked for the night. The caretaker left you in charge of the relay, not the street." CR>)
       (<VERB? EXAMINE>
  <TELL "An old-fashioned lobby with a tiled floor and the lights turned down low. The ticket counter and the plaque face the front door, which is locked for the night. Doorways lead east and west, and a short corridor runs north to the signal booth." CR>)
       (<VERB? LISTEN>
  <TELL "Nothing but the hum of the relay and your own footsteps on the tiles." CR>)>>

<ROUTINE GALLERY-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A long, dim room lined floor to ceiling with glass cases, each with its own little card. It feels like a library of things people almost said." CR>)
       (<VERB? LISTEN>
  <TELL "It is perfectly quiet. Hundreds of messages are in this room, and not one of them is making a sound." CR>)>>

<ROUTINE QUIET-ROOM-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Thick grey carpet, plain walls, one bench and one diagram. Nothing in the Quiet Hall is meant to catch your eye. It is a room for sitting and waiting." CR>)
       (<VERB? LISTEN>
  <TELL "The carpet and walls drink up every sound. Your ears start to ring with the silence." CR>)
       (<VERB? RUB>
  <TELL "The carpet is thick and soft, and your hand leaves a print in it that slowly fades." CR>)>>

<ROUTINE BOOTH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A small booth with glass walls and a worn desk. On the desk are the reading basin, the audition stud and two sending keys: the return key on the left and the memorial key on the right." CR>)
       (<VERB? PUSH>
  <TELL "You'll have to choose one: the return key or " THE ,MEMORIAL-KEY ,PERIOD>)
       (<VERB? RUB>
  <TELL "The glass is warm. You rest your forehead against it for a moment, like all the people before you." CR>)>>

<ROUTINE RETURN-LENS-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
  <COND (,LENS-READ <TELL "Still tilted toward the light, the lens shows the scratched instruction clearly: three cuts on the wooden edge of a spool mean RETURN ONLY. No public forwarding." CR>)
        (T <TELL "Looking straight through, you see the catalogue card of the empty case swim up large and clear. The spool's line says only BLANK. The rim of the lens isn't fixed, though: it hangs loose in its brass collar, and you could tilt it toward the light." CR>)>)
       (<AND <VERB? TILT-LENS MOVE PUSH PULL SPIN> ,LENS-READ>
  <TELL "The lens is already tilted toward the light, and the scratched instruction still shines: three cuts on the wooden edge mean RETURN ONLY." CR>)
       (<VERB? TILT-LENS MOVE PUSH PULL SPIN>
        <SETG LENS-READ T> <SCORE-UPD 3>
        <TELL "You tilt the lens toward the ceiling light. Fine scratches on the glass, invisible a moment ago, catch the light and shine: an old instruction from the relay staff. Three cuts on the wooden edge mean RETURN ONLY. No public forwarding. Someone has underlined the word edge." CR>)
       (<VERB? RUB>
  <TELL "The glass is cool and spotless. The brass collar is worn bright on one side, where many hands have tilted it before you." CR>)
       (<VERB? KNOCK>
  <TELL "Ting. The lens shivers in its collar. It isn't fixed as firmly as it looks." CR>)
       (<VERB? TAKE>
  <TELL "The lens is bolted to its stand. It can tilt, but it can't come with you." CR>)>>

<ROUTINE MESSAGE-SPOOL-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,READING-BASIN> <HELD? ,MESSAGE-SPOOL>>
  <SETG SIGNAL-HEARD <>>
  <MOVE ,MESSAGE-SPOOL ,READING-BASIN>
  <TELL "You set the spool into the basin. It catches and starts to turn, and the audition stud begins to glow on the basin's rim." CR>)
       (<AND <VERB? TAKE> <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <COND (<EQUAL? <ITAKE> T>
               <SETG SIGNAL-HEARD <>>
               <TELL "You lift the spool. The reel stops, the address indicator clears, and both sending keys go dark." CR>)>
        <RTRUE>)
       (<AND <VERB? MUSEUM-PLAY> <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
        <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
               <PERFORM ,V?PUSH ,AUDITION-STUD>)
              (T <TELL "The reel can turn in your hands, but it can't speak. The reading basin in the signal booth can play it." CR>)>
        <RTRUE>)
       (<VERB? SPIN>
        <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
               <TELL "The spindle is already turning the reel. You can hear the recording at the touch of " THE ,AUDITION-STUD ,PERIOD>)
              (T <TELL "You wind half a turn by hand and see that someone folded the loose end twice to keep it from tearing." CR>)>)
       (<AND <VERB? PUSH> <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
        <TELL "The spool has no switch. It takes a basin and a listening ear to get anything out of it." CR>)
       (<VERB? EXAMINE READ>
  <COND (,LENS-READ
    <TELL "A small reel of recording tape on a wooden spool. The paper tag says FOR REVIEW. FILED AS BLANK. Along the wooden edge are three fine, even cuts, exactly the mark the lens described. Whatever the catalogue says, this spool has a private return address: it was meant to go back to one person, not out to everyone." CR>)
   (T <TELL "A small reel of recording tape on a wooden spool, worn smooth where a thumb would rest. The paper tag says FOR REVIEW. FILED AS BLANK. Along the wooden edge are three fine cuts. At first you take them for damage." CR>)>)
       (<VERB? SMELL>
  <TELL "Cedar wood and machine oil, and very faintly, someone's hand cream." CR>)
       (<VERB? LISTEN>
  <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
         <TELL "There is just the whisper of tape passing over the head. Press the audition stud to hear the voice." CR>)
        (T <TELL "Even with your ear a finger's width away, the spool is silent. It needs the reading basin in the signal booth to play." CR>)>)
       (<VERB? RUB>
  <TELL "Your thumb finds the smooth hollow worn into the wood. Someone held this spool exactly this way, again and again." CR>)
       (<VERB? SHAKE>
  <TELL "You give it a careful shake. The tape stays tight on its reel. Whoever wound it took great care." CR>)>>

<ROUTINE HALL-BENCH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A plain wooden bench. Two shallow hollows are worn into the seat, very close together. People seem to have sat here in pairs, shoulder to shoulder, saying nothing." CR>)
       (<VERB? RUB>
  <TELL "The wood is smooth and faintly warm, as if someone got up from it only a moment ago." CR>)
       (<VERB? LISTEN>
  <TELL "You stand still beside the bench and listen. The hall is so quiet you can hear your own heartbeat, and under it, very faintly, the relay humming in the booth." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO MUSEUM-SIT>
  <TELL "You sit in one of the two hollows. The other stays empty beside you, and the hush settles over both. ">
        <COND (,MS-MIRA-BENCH
               <TELL "You put your hands flat on the wood the way Mira described. Only then do you notice that you were about to get up. You stay a little longer." CR>)
              (T <TELL "After a while you get up again; the spool is still waiting to be checked." CR>)>)
       (<VERB? LOOK-UNDER>
  <TELL "Under the bench, the carpet is hardly worn at all. Everyone who sat here kept their feet very still." CR>)
       (<VERB? TAKE MOVE PUSH>
  <TELL "The bench is fixed to the floor, facing the diagram. It has faced that way for a very long time." CR>)>>

<ROUTINE SERVICE-DIAGRAM-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "The diagram shows the relay as a web of lines. Two of them leave the signal booth. The thick line, the MEMORIAL FEED, goes to every speaker under the dome, but it carries only new material chosen in the booth, not the spool itself. The thin line, the RETURN PATH, sends a new acknowledgment back to the sender and nobody else. In one corner someone has drawn a careful line around the part the museum is allowed to keep: the empty space between messages." CR>)
       (<VERB? RUB>
  <TELL "Your finger follows the thin return line across the glass, back to its single, tiny destination." CR>)
       (<VERB? TAKE MOVE>
  <TELL "The diagram is framed and screwed to the wall. It belongs to the building." CR>)>>

<ROUTINE READING-BASIN-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
  <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
         <TELL "The spool turns slowly in the basin. Press the stud to hear it here in the booth, not out on the feed." CR>)
        (T <TELL "A shallow bowl of black glass, made to hold a spool while it plays. It's empty. Set a wooden spool into the basin to play it." CR>)>)
       (<VERB? MUSEUM-PLAY>
        <PERFORM ,V?PUSH ,AUDITION-STUD> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "The glass gives back one bright note. It's the only thing in this booth that doesn't need a speaker." CR>)
       (<VERB? CLOSE> <TELL "The basin has no lid. The sound stays in the booth unless you send something." CR>)
       (<VERB? RUB>
  <TELL "The black glass is warm and very smooth, like a stone kept in a pocket." CR>)
       (<VERB? LISTEN>
  <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN> <TELL "A soft hiss as the spool turns. It won't make a real sound until you press the stud." CR>)
        (T <TELL "A low, patient hum, like a radio between stations." CR>)>)>>

<ROUTINE AUDITION-STUD-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A round brass button beside the basin. Pressing it plays whatever is in the basin through a small speaker here in the booth. Nothing you hear this way leaves the room." CR>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
               <TELL "The speaker clicks once and goes quiet. The basin is empty." CR>)
              (<NOT ,LENS-READ>
               <TELL "A woman's voice says, “I made it.” Then comes a long silence, and the spool runs out. The small address indicator on the desk blinks and asks for the kind of address: public or private? You can't tell yet. The relay staff must have marked their spools somehow; the inspection lens in Dead Letters might show more if you tilt it toward the light." CR>)
              (,SIGNAL-HEARD
               <TELL "The woman says, “I made it.” This time you know how much of the message is the minute after she stops." CR>)
              (T <SETG SIGNAL-HEARD T> <SCORE-UPD 5>
                 <TELL "A woman's voice says, “I made it.” Then, for a whole minute, you hear nothing but her breathing, slow and steady, as if she is waiting for someone to answer. The address indicator matches the three cuts on the spool to the private return register: this was never a public announcement. She was talking to one person, whoever used to wait up for her. Below the basin, both sending keys light up. One offers an uncertain private reply; the other shares only silence with the room. Neither will send her voice." CR>)>)
       (<VERB? MUSEUM-PLAY>
        <PERFORM ,V?PUSH ,AUDITION-STUD> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "You put an ear to the grille. The speaker waits for the stud, not the other way around." CR>)
       (<VERB? RUB>
  <TELL "The brass button is worn into a shallow dip by years of thumbs." CR>)
       (<VERB? TAKE>
  <TELL "It's part of the desk. It's for pressing." CR>)>>

<ROUTINE ADDRESS-INDICATOR-F ()
 <COND (<VERB? EXAMINE READ>
  <COND (<ROUTE-ARMED?>
         <TELL "The little display reads PRIVATE RETURN REGISTER. It matched the three cuts on the spool to one address, and the sending keys are waiting." CR>)
        (T
         <TELL "A small address indicator set into the desk beside the keys. Its display asks PUBLIC OR PRIVATE? and blinks, waiting for a spool to be played and its address marks understood." CR>)>)
       (<VERB? RUB PUSH>
  <TELL "Its glass is warm. It only shows what the booth has worked out; it takes no answer from your finger." CR>)>>

<ROUTINE ROUTE-ARMED? ()
 <AND ,SIGNAL-HEARD <IN? ,MESSAGE-SPOOL ,READING-BASIN>>>

<ROUTINE ROUTING-READY ()
 <COND (<ROUTE-ARMED?> <RTRUE>)
       (T <TELL "The keys stay dark. The address register has nothing to route." CR> <RFALSE>)>>

<ROUTINE RETURN-KEY-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "A small key marked RETURN. A single press sends one new reply back down the private return register to whoever first sent the message. It will not send the woman's voice, and it never touches the public feed. A reply may reach a person who has waited a very long time; you cannot know whether they still want an answer.">
  <COND (<ROUTE-ARMED?> <TELL " It is lit now, softly." CR>) (T <TELL " It is dark." CR>)>)
       (<VERB? PUSH>
        <COND (<ROUTING-READY>
          <SETG MUSEUM-END 1> <SCORE-UPD 12>
          <MS-DISTRICT-CODA>
          <TELL "You type four words into the return register, “Nobody had to wait,” and press the key. The indicator takes an unreasonably long time to answer. Then it prints RECEIVED, and under it a second line that someone must have typed by hand: I STILL LEFT THE LIGHT ON." CR CR "ENDING: PRIVATE RETURN" CR>
          <FINISH>)>
        <RTRUE>)
       (<VERB? LISTEN>
  <TELL "You hear nothing at this end. That was always the point of a private line." CR>)
       (<VERB? RUB>
  <TELL "The return key is worn smooth. Somebody rested a finger on it many times without ever pressing down." CR>)>>

<ROUTINE MEMORIAL-KEY-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "A small key marked MEMORIAL. It can send the minute of silence out to every speaker under the dome, without the voice and without the address: a small public record of someone waiting. The room will share the silence, but the person at the other end will receive no reply.">
  <COND (<ROUTE-ARMED?> <TELL " It is lit now, softly." CR>) (T <TELL " It is dark." CR>)>)
       (<VERB? PUSH>
        <COND (<ROUTING-READY>
          <SETG MUSEUM-END 2> <SCORE-UPD 12>
          <MS-DISTRICT-CODA>
          <TELL "You press the key and send the minute without the voice. Across the dome, every speaker announces nothing at all. You had expected complaints asking what went wrong. Instead, the night dispatcher sends one short message: “Please wait to reset. Someone is still listening.”" CR CR "ENDING: A MINUTE FOR THE LIVING" CR>
          <FINISH>)>
        <RTRUE>)
       (<VERB? LISTEN>
  <TELL "The key is silent. The relay's hum carries on behind it, ready to make a roomful of people stop and listen." CR>)
       (<VERB? RUB>
  <TELL "The memorial key is cool and almost new. It was hardly ever used." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,ADMISSIONS> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "The museum is closing for good. The relay goes dark at dawn. “You don't have to make everything speak,” the caretaker told you." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

<ROUTINE V-TILT-LENS ()
 <TELL "That won't tilt. The inspection lens sits in a movable collar." CR>>

<ROUTINE V-MUSEUM-SIT ()
 <TELL "There isn't room to sit there. The Quiet Hall has a bench." CR>>

<ROUTINE V-MUSEUM-PLAY ()
 <TELL "That's not a recording you can play. The signal booth has a basin for spools." CR>>

<ROUTINE V-MUSEUM-LISTEN ()
 <COND (<EQUAL? ,HERE ,ADMISSIONS> <PERFORM ,V?LISTEN ,LOBBY>)
       (<EQUAL? ,HERE ,DEAD-LETTERS> <PERFORM ,V?LISTEN ,GALLERY>)
       (<EQUAL? ,HERE ,QUIET-HALL> <PERFORM ,V?LISTEN ,QUIET-ROOM>)
       (<NOT <EQUAL? ,HERE ,SIGNAL-BOOTH>> <MS-DISTRICT-LISTEN>)
       (T <PERFORM ,V?LISTEN ,READING-BASIN>)>
 <RTRUE>>

;"Museum districts."

;"Native Zork actions for the additional districts. All world declarations live in dungeon.zil."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>

<GLOBAL MS-DOME-DONE <>>

<GLOBAL MS-DOME-FEED <>>

<GLOBAL MS-DOME-REED <>>

<GLOBAL MS-RETURN-DONE <>>

<GLOBAL MS-RETURN-LOOP <>>

<GLOBAL MS-ROOF-DIM <>>

<GLOBAL MS-ROOF-DONE <>>

<GLOBAL MS-ROOF-SIGHT <>>

<GLOBAL MS-SHOP-DONE <>>

<GLOBAL MS-SHOP-GLASS <>>

<GLOBAL MS-STORE-CHECK <>>

<GLOBAL MS-STORE-DONE <>>

<GLOBAL MS-STORE-MASK <>>

<GLOBAL MS-TRANSIT-DIAL <>>

<GLOBAL MS-TRANSIT-DONE <>>

<ROUTINE MS-DISTRICT-CODA ()
 <COND (<OR ,MS-RETURN-DONE ,MS-STORE-DONE ,MS-DOME-DONE ,MS-SHOP-DONE ,MS-TRANSIT-DONE ,MS-ROOF-DONE>
        <TELL "Back in the booth, the spaces between sounds don't seem quite as empty." CR>
        <COND (,MS-RETURN-DONE <TELL "You know now how a reply can differ without erasing what came first." CR>)>
        <COND (,MS-STORE-DONE <TELL "You leave the recovered sound present but do not give it a public label." CR>)>
        <COND (,MS-DOME-DONE <TELL "The interval is measured without sending another person’s silence through the city." CR>)>
        <COND (,MS-SHOP-DONE <TELL "The marks show a difference without naming the person who made it." CR>)>
        <COND (,MS-TRANSIT-DONE <TELL "For once the register does not treat an empty place as a failure." CR>)>
        <COND (,MS-ROOF-DONE <TELL "Somebody can stay after the watch without the city having to know." CR>)>)>>

<ROUTINE MS-REGISTER-RACK-F ()
 <COND (<VERB? EXAMINE> <TELL "Address books were kept flat here so a curled edge could not expose a name." CR>)
       (<VERB? SEARCH> <TELL "A divider reads DEPOSIT IS NOT PERMISSION. Under it are trays for learning the equipment, without touching a real destination." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-REGISTER-RACK>> <TELL "You leave the register rack in its place. Address books were kept flat here so a curled edge could not expose a name." CR>)>>

<ROUTINE MS-DUMMY-SEAL-F ()
 <COND (<VERB? EXAMINE> <TELL "It says PRACTICE in raised letters and has a cord so a trainee can bring it back." CR>)
       (<VERB? RUB> <TELL "The raised letters are worn almost flat. Trainees must have spent a long time trying to learn which things they could safely touch." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DUMMY-SEAL>> <TELL "You leave the dummy seal in its place. It says PRACTICE in raised letters and has a cord so a trainee can bring it back." CR>)>>

<ROUTINE MS-HINGED-GRILLE-F ()
 <COND (<VERB? EXAMINE> <TELL "The delicate hinge is original; the space behind it is deliberately empty." CR>)
       (<VERB? OPEN> <TELL "The grille opens away from your sleeves. A clerk used to check that nobody's coat caught, as a coat might pull the whole row of drawers open." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-HINGED-GRILLE>> <TELL "You leave the hinged grille in its place. The delicate hinge is original; the space behind it is deliberately empty." CR>)>>

<ROUTINE MS-DRUM-BRAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "It is built to rest on the barrel without keeping it from turning by hand." CR>)
       (<VERB? LOWER> <TELL "You lower the brake, and drag takes the last fraction of a turn away. Nothing here is plugged into the rest of the museum." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DRUM-BRAKE>> <TELL "You leave the drum brake in its place. It is built to rest on the barrel without keeping it from turning by hand." CR>)>>

<ROUTINE MS-WAX-SLIP-F ()
 <COND (<VERB? EXAMINE> <TELL "The writing is gray wax rubbed into black paper. No addresses appear underneath it." CR>)
       (<VERB? READ> <TELL "“Use the practice lead to bridge the return socket. The other socket still has a real address.” Someone has drawn a bar through OTHER for emphasis." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WAX-SLIP>> <TELL "You leave the wax slip in its place. The writing is gray wax rubbed into black paper. No addresses appear underneath it." CR>)>>

<ROUTINE MS-LEAD-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <TELL "A practice lead lies in a shallow recess. Its protective sleeve has been repaired with a paper label.">)
              (T <TELL "The recess is empty apart from the outline of two connectors.">)>
        <TELL " North leads to Inspector's Bench. West leads to Seal Booth. East leads to Circuit Bay. South leads to Tone Fold." CR>)>>

<ROUTINE MS-PRACTICE-LEAD-F ()
 <COND (<VERB? EXAMINE> <TELL "One end is flat, one round: the round one belongs to the test circuit. You could take it without exposing any record." CR>)
       (<VERB? RUB> <TELL "The repair is warm at the join. The flat end is too wide to push into the public socket by mistake." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,MS-LEAD-LOCKER> <FSET ,MS-PRACTICE-LEAD ,NDESCBIT>)
              (T <FCLEAR ,MS-PRACTICE-LEAD ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE MS-RETURN-SOCKET-F ()
 <COND (<VERB? EXAMINE> <TELL "Two spring contacts sit at different depths. The label says to fit the practice lead, not a recording." CR>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,MS-RETURN-SOCKET>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-PRACTICE-LEAD>> <TELL "The return socket takes the practice lead, not a recording or another personal object." CR>)
              (,MS-RETURN-LOOP <TELL "The round end fits. A small test contact springs up. You take the lead back with you; the isolated demonstration stays armed." CR>)
              (T <SETG MS-RETURN-LOOP T> <TELL "The round end fits. A small test contact springs up. You take the lead back with you; the isolated demonstration stays armed." CR>)>)
       (<VERB? LISTEN> <TELL "You hear a shuttle close one contact and leave the other open. With the lead attached, the other contact will send a test tone back to itself." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-RETURN-SOCKET>> <TELL "You leave the return socket in its place. Two spring contacts sit at different depths. The label says to fit the practice lead, not a recording." CR>)>>

<ROUTINE MS-PARITY-GLASS-F ()
 <COND (<VERB? EXAMINE> <TELL "The glass has a pale line on the unlit side. Turning it lets you compare two traces without reading their addresses." CR>)
       (<VERB? TURN SPIN> <TELL "The two traces start together and finish apart. Whatever the signal did, the reply was not simply a copy." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PARITY-GLASS>> <TELL "You leave the parity glass in its place. The glass has a pale line on the unlit side. Turning it lets you compare two traces without reading their addresses." CR>)>>

<ROUTINE MS-CORK-PANEL-F ()
 <COND (<VERB? EXAMINE> <TELL "Its corners are much darker than the centre. Someone must have leaned in to hear something through it." CR>)
       (<VERB? KNOCK> <TELL "Your knock is dull at first. The return from the other side is dull too, almost late enough to be somebody knocking back." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CORK-PANEL>> <TELL "You leave the cork panel in its place. Its corners are much darker than the centre. Someone must have leaned in to hear something through it." CR>)>>

<ROUTINE MS-VERIFICATION-BELL-F ()
 <COND (<VERB? EXAMINE> <TELL "Instead of a clapper, a magnetic pin holds a narrow gap above its inner edge." CR>)
       (<VERB? KNOCK>
        <COND (<NOT ,MS-RETURN-LOOP> <TELL "The bell gives one flat note. There is no return path in the circuit." CR>)
              (,MS-RETURN-DONE <TELL "One note goes out. The note that comes back is shorter. The bell confirms a reply need not copy the message." CR>)
              (T <SETG MS-RETURN-DONE T> <SCORE-UPD 5> <TELL "One note goes out. The note that comes back is shorter. The bell confirms a reply need not copy the message." CR>)>)
       (<VERB? LISTEN> <TELL "A knock might make this bell speak, but only a working return loop can make the tone repeat at a distance." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-VERIFICATION-BELL>> <TELL "You leave the verification bell in its place. Instead of a clapper, a magnetic pin holds a narrow gap above its inner edge." CR>)>>

<ROUTINE MS-EMPTY-INSCRIBER-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-RETURN-DONE <TELL "The test inscriber has marked a return without writing down who returned it." CR>) (T <TELL "Only the part that marks a successful test has been left in the machine. Its type cannot print any other mark." CR>)>)
       (<VERB? SEARCH> <TELL "Under the bed is a line of periods. The last test clerk printed neither a name nor a date." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-EMPTY-INSCRIBER>> <TELL "You leave the empty inscriber in its place. Only the part that marks a successful test has been left in the machine. Its type cannot print any other mark." CR>)>>

<ROUTINE MS-TRANSFER-WRAPPER-F ()
 <COND (<VERB? EXAMINE> <TELL "Three previous labels have been carefully lifted without peeling the paper underneath." CR>)
       (<VERB? READ> <TELL "“A recording has an owner, not a date.” The next line stops at DELETE, as if there should be another word." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TRANSFER-WRAPPER>> <TELL "You leave the transfer wrapper in its place. Three previous labels have been carefully lifted without peeling the paper underneath." CR>)>>

<ROUTINE MS-FOAM-CRADLE-F ()
 <COND (<VERB? EXAMINE> <TELL "Small pieces of foam were trimmed out of its edges to fit the spool without trapping it." CR>)
       (<VERB? PUSH> <TELL "Your fingers disappear a little. The cradle does not take the spool's shape until you stop pressing." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-FOAM-CRADLE>> <TELL "You leave the foam cradle in its place. Small pieces of foam were trimmed out of its edges to fit the spool without trapping it." CR>)>>

<ROUTINE MS-LACQUER-BRUSH-F ()
 <COND (<VERB? EXAMINE> <TELL "The handle is worn on two opposite sides. It has passed through left and right hands." CR>)
       (<VERB? SMELL> <TELL "It smells of oil and hard air, like a public pool the moment you open a door onto it in winter." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-LACQUER-BRUSH>> <TELL "You leave the lacquer brush in its place. The handle is worn on two opposite sides. It has passed through left and right hands." CR>)>>

<ROUTINE MS-DISPOSAL-LIST-F ()
 <COND (<VERB? EXAMINE> <TELL "One column says HELD TOO LONG. A second, narrower one, says HELD WITHOUT ASKING." CR>)
       (<VERB? READ>
        <COND (,MS-STORE-CHECK <TELL "The second column was introduced by somebody who kept their name off the form. No indication they thought the decision had to be theirs." CR>)
              (T <SETG MS-STORE-CHECK T> <TELL "The second column was introduced by somebody who kept their name off the form. No indication they thought the decision had to be theirs." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DISPOSAL-LIST>> <TELL "You leave the disposal list in its place. One column says HELD TOO LONG. A second, narrower one, says HELD WITHOUT ASKING." CR>)>>

<ROUTINE MS-PEELING-STRIP-F ()
 <COND (<VERB? EXAMINE> <TELL "The old glue has come away cleanly. The reverse is blank, which makes it difficult to tell what was removed." CR>)
       (<VERB? MOVE> <TELL "You lift its edge. The strip is a new practice label; the sign it came from has already been returned." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PEELING-STRIP>> <TELL "You leave the peeling strip in its place. The old glue has come away cleanly. The reverse is blank, which makes it difficult to tell what was removed." CR>)>>

<ROUTINE MS-IMPRESSION-TRAY-F ()
 <COND (<VERB? EXAMINE> <TELL "The faint marks around the centre rectangle make it clear something was checked but not kept." CR>)
       (<VERB? LOOK-INSIDE> <TELL "The shallowest slot is the only one with a zero mark at the bottom. A space may be left unfilled and still be part of the record." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-IMPRESSION-TRAY>> <TELL "You leave the impression tray in its place. The faint marks around the centre rectangle make it clear something was checked but not kept." CR>)>>

<ROUTINE MS-BLANK-BLOCK-F ()
 <COND (<VERB? EXAMINE> <TELL "It was cast with no name on it. A cork back allows it to be laid on a bench without slipping." CR>)
       (<VERB? RUB> <TELL "You rub a thumb across the front. Something with no letters on it can still belong here; the clerk left a place to set it back." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-BLANK-BLOCK>> <TELL "You leave the blank block in its place. It was cast with no name on it. A cork back allows it to be laid on a bench without slipping." CR>)>>

<ROUTINE MS-MASK-FRAME-F ()
 <COND (<VERB? EXAMINE> <TELL "The frame sits upside down so its face can drop into place without pushing the paper aside." CR>)
       (<VERB? LOWER>
        <COND (,MS-STORE-MASK <TELL "It lowers without changing what lies underneath. A record can be acknowledged without anything on it being made visible." CR>)
              (T <SETG MS-STORE-MASK T> <TELL "It lowers without changing what lies underneath. A record can be acknowledged without anything on it being made visible." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-MASK-FRAME>> <TELL "You leave the mask frame in its place. The frame sits upside down so its face can drop into place without pushing the paper aside." CR>)>>

<ROUTINE MS-EXPIRY-LEVER-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-STORE-DONE <TELL "The clear cover holds the practice slip. Its catalogue column is still blank." CR>) (T <TELL "The lever is stiff. The slip still lies on the open tray." CR>)>)
       (<VERB? MOVE>
        <COND (<NOT <AND ,MS-STORE-CHECK ,MS-STORE-MASK>> <TELL "You leave the slip where it is. The tray is not ready." CR>)
              (,MS-STORE-DONE <TELL "The clear cover holds the practice slip. Its catalogue column is still blank." CR>)
              (T <SETG MS-STORE-DONE T> <SCORE-UPD 5> <TELL "The lever drops. The unnumbered slip lies under a transparent cover: still present, no longer a public entry." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-EXPIRY-LEVER>> <TELL "You leave the expiry lever in its place. The lever is stiff. The slip still lies on the open tray." CR>)>>

<ROUTINE MS-TWO-WAY-SHELF-F ()
 <COND (<VERB? EXAMINE> <TELL "One edge is rubbed by hands taking things off. The other is rubbed by hands putting them back." CR>)
       (<VERB? PUSH> <TELL "The shelf shivers and stops against the uprights. It moves, but it will not turn someone's return into a new intake." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TWO-WAY-SHELF>> <TELL "You leave the two-way shelf in its place. One edge is rubbed by hands taking things off. The other is rubbed by hands putting them back." CR>)>>

<ROUTINE MS-THERMOMETER-BULB-F ()
 <COND (<VERB? EXAMINE> <TELL "The scale is marked in pencil only, and its highest mark has faded first." CR>)
       (<VERB? RUB> <TELL "For a moment the temperature climbs from your finger. Once you take it away the museum has room to be cold again." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-THERMOMETER-BULB>> <TELL "You leave the thermometer bulb in its place. The scale is marked in pencil only, and its highest mark has faded first." CR>)>>

<ROUTINE MS-SPEAKER-SKIRT-F ()
 <COND (<VERB? EXAMINE> <TELL "Sound once travelled out from all sides. The bottom lip has a narrow gap so the stair could stay quiet." CR>)
       (<VERB? LISTEN> <TELL "The air under the skirt sounds unfamiliar and slightly hollow, as if it belongs to more than one room." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SPEAKER-SKIRT>> <TELL "You leave the speaker skirt in its place. Sound once travelled out from all sides. The bottom lip has a narrow gap so the stair could stay quiet." CR>)>>

<ROUTINE MS-BROADCAST-DIAGRAM-F ()
 <COND (<VERB? EXAMINE> <TELL "The test loop is blue. The line to the public speakers is black and ends at a real address." CR>)
       (<VERB? READ> <TELL "“Drop the black feed before checking the dry reed. A silent test is no reason to use a live address.”" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-BROADCAST-DIAGRAM>> <TELL "You leave the broadcast diagram in its place. The test loop is blue. The line to the public speakers is black and ends at a real address." CR>)>>

<ROUTINE MS-ECHO-COLLAR-F ()
 <COND (<VERB? EXAMINE> <TELL "A thin wedge holds one curve a little farther out than the other." CR>)
       (<VERB? TURN SPIN> <TELL "The two echoes draw apart. One is definitely a return, not a person who happened to say the same thing." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ECHO-COLLAR>> <TELL "You leave the echo collar in its place. A thin wedge holds one curve a little farther out than the other." CR>)>>

<ROUTINE MS-DRY-REED-F ()
 <COND (<VERB? EXAMINE> <TELL "It can measure a one-second dry interval without sending speech. Its lower pin only swings free with the public feed isolated." CR>)
       (<VERB? KNOCK>
        <COND (<NOT ,MS-DOME-FEED> <TELL "The reed’s lower pin is stuck while the public feed is live." CR>)
              (,MS-DOME-REED <TELL "Your knock sets the reed swinging; it ends without making the cone speak. That counts as a test, not as a message." CR>)
              (T <SETG MS-DOME-REED T> <TELL "Your knock sets the reed swinging; it ends without making the cone speak. That counts as a test, not as a message." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DRY-REED>> <TELL "You leave the dry reed in its place. It can measure a one-second dry interval without sending speech. Its lower pin only swings free with the public feed isolated." CR>)>>

<ROUTINE MS-CLOTH-SPEAKER-F ()
 <COND (<VERB? EXAMINE> <TELL "The outer cloth is softer than the cloth touching its narrow end." CR>)
       (<VERB? RUB> <TELL "You hear the jacket against your finger and almost think it belongs to a person standing near you in the dark." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CLOTH-SPEAKER>> <TELL "You leave the cloth speaker in its place. The outer cloth is softer than the cloth touching its narrow end." CR>)>>

<ROUTINE MS-FEED-SWITCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The label names both ends of the black feed. There is no note about where the city might have rerouted it since." CR>)
       (<VERB? LOWER>
        <COND (,MS-DOME-FEED <TELL "You lower the switch. The black feed stays disconnected even after you take your hand away." CR>)
              (T <SETG MS-DOME-FEED T> <TELL "You lower the switch. The black feed stays disconnected even after you take your hand away." CR>)>)
       (<VERB? RAISE> <TELL "A red safety pin keeps the disconnected feed down. A test cannot send anything to the city." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-FEED-SWITCH>> <TELL "You leave the feed switch in its place. The label names both ends of the black feed. There is no note about where the city might have rerouted it since." CR>)>>

<ROUTINE MS-MUTED-HORN-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a seam across one quadrant, fitted without a single sharp edge showing." CR>)
       (<VERB? LISTEN> <TELL "The horn has no echo of its own. Its designer thought about people who could hear the room when it didn't make noise." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-MUTED-HORN>> <TELL "You leave the muted horn in its place. There is a seam across one quadrant, fitted without a single sharp edge showing." CR>)>>

<ROUTINE MS-THICK-STRAP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is cut from a strip originally used to hold a door open for a line of people." CR>)
       (<VERB? MOVE> <TELL "It goes taut, then gives slightly. A shelf that will not move in a crowd can still move a little for one hand." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-THICK-STRAP>> <TELL "You leave the thick strap in its place. It is cut from a strip originally used to hold a door open for a line of people." CR>)>>

<ROUTINE MS-ISOLATION-STUD-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-DOME-DONE <TELL "One pale circle records a proven interval. The city heard no test." CR>) (T <TELL "It marks an interval without broadcasting it. The stud is dark." CR>)>)
       (<VERB? PUSH>
        <COND (<NOT <AND ,MS-DOME-FEED ,MS-DOME-REED>> <TELL "The stud does not register. The feed is still live and the reed has not been tested." CR>)
              (,MS-DOME-DONE <TELL "One pale circle records a proven interval. The city heard no test." CR>)
              (T <SETG MS-DOME-DONE T> <SCORE-UPD 5> <TELL "One white circle expands and contracts without being heard. Nobody out in the city had to be woken to prove this circuit works." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ISOLATION-STUD>> <TELL "You leave the isolation stud in its place. It marks an interval without broadcasting it. The stud is dark." CR>)>>

<ROUTINE MS-SILENCE-COUNTER-F ()
 <COND (<VERB? EXAMINE> <TELL "The scale runs from ONE PERSON to ROOMFUL. There is no setting for everyone." CR>)
       (<VERB? READ> <TELL "The needle is not at zero. It is counting how many people can choose to stay without being asked to listen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SILENCE-COUNTER>> <TELL "You leave the silence counter in its place. The scale runs from ONE PERSON to ROOMFUL. There is no setting for everyone." CR>)>>

<ROUTINE MS-TEST-SCORECARD-F ()
 <COND (<VERB? EXAMINE> <TELL "The embossed line near the bottom leaves room to record one quiet test, not its contents." CR>)
       (<VERB? LOOK-UNDER> <TELL "On the back someone wiped away the words PASS or FAIL but left the date. The night this happened mattered." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TEST-SCORECARD>> <TELL "You leave the test scorecard in its place. The embossed line near the bottom leaves room to record one quiet test, not its contents." CR>)>>

<ROUTINE MS-ENAMEL-BADGE-F ()
 <COND (<VERB? EXAMINE> <TELL "Some of the last letters have chipped away. They could not make the lettering smaller without losing the job title." CR>)
       (<VERB? READ> <TELL "“Maintenance staff deserve the same quiet as the people who wrote the history.” The enamel didn't have room for a signature." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ENAMEL-BADGE>> <TELL "You leave the enamel badge in its place. Some of the last letters have chipped away. They could not make the lettering smaller without losing the job title." CR>)>>

<ROUTINE MS-CUTTING-JIG-F ()
 <COND (<VERB? EXAMINE> <TELL "The jaws have soft edges to avoid marking anything more clearly than intended." CR>)
       (<VERB? PUSH> <TELL "The left jaw moves without the right. This jig could make a mark without taking anything off the edge it was meant to identify." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CUTTING-JIG>> <TELL "You leave the cutting jig in its place. The jaws have soft edges to avoid marking anything more clearly than intended." CR>)>>

<ROUTINE MS-TUNING-FORK-F ()
 <COND (<VERB? EXAMINE> <TELL "The two arms are different shades of dull metal because one has been repaired." CR>)
       (<VERB? LISTEN> <TELL "Even when it just begins to ring, the repaired arm makes the same note. The repair was not meant to go on display." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TUNING-FORK>> <TELL "You leave the tuning fork in its place. The two arms are different shades of dull metal because one has been repaired." CR>)>>

<ROUTINE MS-PERFORATION-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "Looking through it, you see more procedure than message. A training card can be read if the hand prism is set into the holder." CR>)
       (<VERB? READ> <TELL "One row is meant to be covered. A pencilled instruction in the corner reads: compare the two holes left after the covered row." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PERFORATION-SCREEN>> <TELL "You leave the perforation screen in its place. Looking through it, you see more procedure than message. A training card can be read if the hand prism is set into the holder." CR>)>>

<ROUTINE MS-FINISHERS-SHOP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,MS-HAND-PRISM ,HERE> <TELL "A hand prism stands on three felt feet. Someone has left the place where a fourth foot used to go uncovered.">)
              (T <TELL "Three pale felt marks remain where the hand prism stood.">)>
        <TELL " East leads to Cutting Shelf. South leads to Tuning Corner. North leads to Pattern Well. West leads to Practice Loft." CR>)>>

<ROUTINE MS-HAND-PRISM-F ()
 <COND (<VERB? EXAMINE> <TELL "A bevel was ground off one side so a worker could tell by touch which side lights the perforation screen. It is small enough to carry." CR>)
       (<VERB? TURN SPIN> <TELL "Flipped, it makes the brass edge disappear behind its reflection. A training mark is easy to see if you turn the glass the right way." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,MS-FINISHERS-SHOP> <FSET ,MS-HAND-PRISM ,NDESCBIT>)
              (T <FCLEAR ,MS-HAND-PRISM ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE MS-PRISM-HOLDER-F ()
 <COND (<VERB? EXAMINE> <TELL "The felt in its floor is worn flat into the outline of the hand prism. Its outer wall is made to stop light spilling across the screen." CR>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,MS-PRISM-HOLDER>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-HAND-PRISM>> <TELL "Only the hand prism fits the felt bed." CR>)
              (,MS-SHOP-GLASS <TELL "The two small corners fit exactly. The tester holds the training card in the light while you take the hand prism out again." CR>)
              (T <SETG MS-SHOP-GLASS T> <TELL "The two small corners fit exactly. The tester holds the training card in the light while you take the hand prism out again." CR>)>)
       (<VERB? RUB> <TELL "You feel a chipped corner under the lip, left where somebody took the glass out in a hurry." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PRISM-HOLDER>> <TELL "You leave the prism holder in its place. The felt in its floor is worn flat into the outline of the hand prism. Its outer wall is made to stop light spilling across the screen." CR>)>>

<ROUTINE MS-TRAINING-CARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Two rows resemble an address, but the card has no contact strips and cannot enter a register." CR>)
       (<VERB? READ> <TELL "The two holes differ by one column. It was always possible to mark a true difference without giving anyone's address away." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TRAINING-CARD>> <TELL "You leave the training card in its place. Two rows resemble an address, but the card has no contact strips and cannot enter a register." CR>)>>

<ROUTINE MS-CARBON-PAD-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-SHOP-DONE <TELL "Two untitled spots interrupt the light. Neither points to the owner of anything." CR>) (T <TELL "Dark patches mark the places used by people who always signed on the same line." CR>)>)
       (<VERB? LOOK-UNDER> <TELL "A blank scrap was prepared for somebody who did not know their own employee number." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CARBON-PAD>> <TELL "You leave the carbon pad in its place. Dark patches mark the places used by people who always signed on the same line." CR>)>>

<ROUTINE MS-NAMEPLATE-TRAY-F ()
 <COND (<VERB? EXAMINE> <TELL "Marks around the clean patch show that more than one plate had the same holder." CR>)
       (<VERB? SEARCH> <TELL "One punched letter is caught in the lining. It tells you something was once here, not who it was." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-NAMEPLATE-TRAY>> <TELL "You leave the nameplate tray in its place. Marks around the clean patch show that more than one plate had the same holder." CR>)>>

<ROUTINE MS-RELEASE-CATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "With the hand prism in the holder, the catch releases the screen to project the training difference and no address." CR>)
       (<VERB? MOVE>
        <COND (<NOT ,MS-SHOP-GLASS> <TELL "The shutter goes up and only shows a square of blank brass. The holder in Pattern Well is empty." CR>)
              (,MS-SHOP-DONE <TELL "The lamp throws two small spots onto the work surface. One is a little lower than the other. A hand could cover either one without changing its mate." CR>)
              (T <SETG MS-SHOP-DONE T> <SCORE-UPD 5> <TELL "The lamp throws two small spots onto the work surface. One is a little lower than the other. A hand could cover either one without changing its mate." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-RELEASE-CATCH>> <TELL "You leave the release catch in its place. With the hand prism in the holder, the catch releases the screen to project the training difference and no address." CR>)>>

<ROUTINE MS-WORK-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "The wear at the front has the shape of a bench no longer in the room." CR>)
       (<VERB? RUB> <TELL "You feel one rough seam at the corner. The apron will hold a small object even when the wearer turns it inside out." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WORK-APRON>> <TELL "You leave the work apron in its place. The wear at the front has the shape of a bench no longer in the room." CR>)>>

<ROUTINE MS-TIMETABLE-SLEEVE-F ()
 <COND (<VERB? EXAMINE> <TELL "The emptiest cells are marked WAIT, not INVALID. The museum once had dispatchers as well as visitors." CR>)
       (<VERB? READ> <TELL "“Find the arrival on the transit clock. Leave the waiting cell beside it empty.” The line terminates before any name is printed." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TIMETABLE-SLEEVE>> <TELL "You leave the timetable sleeve in its place. The emptiest cells are marked WAIT, not INVALID. The museum once had dispatchers as well as visitors." CR>)>>

<ROUTINE MS-PARCEL-SCALE-F ()
 <COND (<VERB? EXAMINE> <TELL "A second pointer measures the weight of the container before anything goes in it." CR>)
       (<VERB? PUSH> <TELL "When pressed, the two pointers move at different times. One is measuring your finger, the other everything your finger had to push through." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PARCEL-SCALE>> <TELL "You leave the parcel scale in its place. A second pointer measures the weight of the container before anything goes in it." CR>)>>

<ROUTINE MS-SORTING-TRAY-F ()
 <COND (<VERB? EXAMINE> <TELL "The raised corners catch paper strips when a train moves off. The low corners let a tray be emptied in a hurry." CR>)
       (<VERB? SEARCH> <TELL "A thin slip under the ledge says ARRIVED but does not name anybody." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SORTING-TRAY>> <TELL "You leave the sorting tray in its place. The raised corners catch paper strips when a train moves off. The low corners let a tray be emptied in a hurry." CR>)>>

<ROUTINE MS-WINDOW-SHADE-F ()
 <COND (<VERB? EXAMINE> <TELL "It finishes with a roll of cloth that would keep a passenger from pinching a finger on the sill." CR>)
       (<VERB? LOWER> <TELL "Lowered halfway, it leaves enough light to see the seat and none to see beyond it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WINDOW-SHADE>> <TELL "You leave the window shade in its place. It finishes with a roll of cloth that would keep a passenger from pinching a finger on the sill." CR>)>>

<ROUTINE MS-ARRIVAL-DIAL-F ()
 <COND (<VERB? EXAMINE> <TELL "It labels a particular arrival, but not the person who saw it. The WAIT cell on the timetable deliberately has no name." CR>)
       (<VERB? TURN SPIN>
        <COND (,MS-TRANSIT-DIAL <TELL "You turn the arrival to meet the chipped mark. The empty cell below stays just as empty as before." CR>)
              (T <SETG MS-TRANSIT-DIAL T> <TELL "You turn the arrival to meet the chipped mark. The empty cell below stays just as empty as before." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ARRIVAL-DIAL>> <TELL "You leave the arrival dial in its place. It labels a particular arrival, but not the person who saw it. The WAIT cell on the timetable deliberately has no name." CR>)>>

<ROUTINE MS-DELAY-TICKET-F ()
 <COND (<VERB? EXAMINE> <TELL "The paper has been handled more often on one side. Somebody was offered a reason they did not want to hear again." CR>)
       (<VERB? READ> <TELL "“You can wait somewhere without becoming a public reason for a delay.” The conductor kept the rest of the ticket." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DELAY-TICKET>> <TELL "You leave the delay ticket in its place. The paper has been handled more often on one side. Somebody was offered a reason they did not want to hear again." CR>)>>

<ROUTINE MS-CROSSING-MAT-F ()
 <COND (<VERB? EXAMINE> <TELL "Threads at the bent edge have worn thin. The edges of the level centre are still whole." CR>)
       (<VERB? RUB> <TELL "You rub the thin part until it warms. A steady stream of heels went over that edge simply to leave somebody room." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CROSSING-MAT>> <TELL "You leave the crossing mat in its place. Threads at the bent edge have worn thin. The edges of the level centre are still whole." CR>)>>

<ROUTINE MS-ROUTE-MAP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is no mark for the seat next to the conductor. People had learned where it was without being told." CR>)
       (<VERB? READ> <TELL "The route is marked TO BE READ HERE. Someone added a dot where the train waits, not where it comes from." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ROUTE-MAP>> <TELL "You leave the route map in its place. There is no mark for the seat next to the conductor. People had learned where it was without being told." CR>)>>

<ROUTINE MS-SEAT-CATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Somebody engineered it to stay open without needing to leave a coat to save the seat." CR>)
       (<VERB? RAISE MOVE PUSH OPEN> <TELL "Raised, it holds. An empty seat might still be intended for somebody even if no coat stands in for them. You leave the slats as you found them." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SEAT-CATCH>> <TELL "You leave the seat catch in its place. Somebody engineered it to stay open without needing to leave a coat to save the seat." CR>)>>

<ROUTINE MS-LAST-PLATFORM-F (ARG)
 <COND (<EQUAL? .ARG ,M-LOOK>
        <COND (<FSET? ,MS-DISPATCH-SHUTTER ,OPENBIT>
               <TELL "The raised dispatch shutter frames a single arrival time. Beyond it one seat remains blank.">)
              (T <TELL "The dispatch shutter covers the mock timetable display.">)>
        <TELL " East leads to Waiting Room. South leads to Off-duty Room." CR>
        <RTRUE>)>>

<ROUTINE MS-DISPATCH-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-TRANSIT-DONE <TELL "There is an arrival reading and an empty seat beside it. The display does not flash an error." CR>) (T <TELL "The note on the back says not to approve a name. It asks for the dial to be set to the recorded arrival instead." CR>)>)
       (<VERB? OPEN>
        <COND (<NOT ,MS-TRANSIT-DIAL> <TELL "The display has no arrival to show. The dial on the Transit Clock stands at its rest position." CR>)
              (,MS-TRANSIT-DONE <TELL "There is an arrival reading and an empty seat beside it. The display does not flash an error." CR>)
              (T <FSET ,MS-DISPATCH-SHUTTER ,OPENBIT> <SETG MS-TRANSIT-DONE T> <SCORE-UPD 5> <TELL "The open shutter shows the arrival time and a narrow blank beside it. For once the blank is not treated as an error." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MS-DISPATCH-SHUTTER ,OPENBIT>
               <TELL "A brass catch keeps the shutter raised until the arrival is cleared. The waiting cell stays blank." CR>)
              (T <TELL "The dispatch shutter is already down." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DISPATCH-SHUTTER>> <TELL "You leave the dispatch shutter in its place. The note on the back says not to approve a name. It asks for the dial to be set to the recorded arrival instead." CR>)>>

<ROUTINE MS-STAFF-MUG-F ()
 <COND (<VERB? EXAMINE> <TELL "Someone keeps turning the handle inward so it can't catch on the coat behind it." CR>)
       (<VERB? SMELL> <TELL "It smells faintly of tea left to cool, not of a person who deliberately planned to leave it unsipped." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-STAFF-MUG>> <TELL "You leave the staff mug in its place. Someone keeps turning the handle inward so it can't catch on the coat behind it." CR>)>>

<ROUTINE MS-NIGHT-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "There is one deep finger mark near the end where everybody must find the start." CR>)
       (<VERB? RUB> <TELL "You feel a small snag to the left of the join. Somebody added it so a person can find the rail when the light is out." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-NIGHT-RAIL>> <TELL "You leave the night rail in its place. There is one deep finger mark near the end where everybody must find the start." CR>)>>

<ROUTINE MS-LAMP-HOOD-F ()
 <COND (<VERB? EXAMINE> <TELL "It spreads just enough light for a single visitor without asking people in other rooms to look over." CR>)
       (<VERB? CLOSE>
        <COND (,MS-ROOF-DIM <TELL "You close it down to a slit. The steps stay legible, but the light stops looking out for someone." CR>)
              (T <SETG MS-ROOF-DIM T> <FCLEAR ,MS-LAMP-HOOD ,OPENBIT> <TELL "You close it down to a slit. The steps stay legible, but the light stops looking out for someone." CR>)>)
       (<VERB? OPEN> <FSET ,MS-LAMP-HOOD ,OPENBIT> <SETG MS-ROOF-DIM <>> <TELL "The broad beam lights the opposite stairs and the rooms below." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-LAMP-HOOD>> <TELL "You leave the lamp hood in its place. It spreads just enough light for a single visitor without asking people in other rooms to look over." CR>)>>

<ROUTINE MS-WEATHER-GLASS-F ()
 <COND (<VERB? EXAMINE> <TELL "The line inside the glass is cleanest where the needle was most often low." CR>)
       (<VERB? RUB> <TELL "You clear a little mist with the soft part of your hand. There is no storm tonight, just time for the roof to cool." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WEATHER-GLASS>> <TELL "You leave the weather glass in its place. The line inside the glass is cleanest where the needle was most often low." CR>)>>

<ROUTINE MS-SIGHT-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <TELL "A slant cut lets you see down into the empty sideline, not the faces in the opposite building." CR>)
       (<VERB? OPEN>
        <COND (,MS-ROOF-SIGHT <TELL "You open it and watch the public line give way to a dark route you could have walked without being seen." CR>)
              (T <SETG MS-ROOF-SIGHT T> <FSET ,MS-SIGHT-SHUTTER ,OPENBIT> <TELL "You open it and watch the public line give way to a dark route you could have walked without being seen." CR>)>)
       (<VERB? CLOSE> <FCLEAR ,MS-SIGHT-SHUTTER ,OPENBIT> <SETG MS-ROOF-SIGHT <>> <TELL "The slant disappears; you cannot check the sideline through a closed shutter." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SIGHT-SHUTTER>> <TELL "You leave the sight shutter in its place. A slant cut lets you see down into the empty sideline, not the faces in the opposite building." CR>)>>

<ROUTINE MS-COPPER-CATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Older rain has left rings inside it; the nearest ring is thinner than the others." CR>)
       (<VERB? LISTEN> <TELL "A single drop from the roof lands inside the last ring. It makes less sound than you thought it would." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-COPPER-CATCH>> <TELL "You leave the copper catch in its place. Older rain has left rings inside it; the nearest ring is thinner than the others." CR>)>>

<ROUTINE MS-WINDOW-BLANK-F ()
 <COND (<VERB? EXAMINE> <TELL "The board stops a lamp reflection without taking away the view from inside." CR>)
       (<VERB? PUSH> <TELL "You push it deeper into its groove. A person could stay behind it and see out without becoming visible from the opposite stairs." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WINDOW-BLANK>> <TELL "You leave the window blank in its place. The board stops a lamp reflection without taking away the view from inside." CR>)>>

<ROUTINE MS-DUMMY-PLUG-F ()
 <COND (<VERB? EXAMINE> <TELL "Brass contact points are blank. The little sleeve says it holds a place when the line has to be kept clear." CR>)
       (<VERB? MOVE> <TELL "It slides out without interrupting anything. You are still holding something that was made to be put back, not to conduct." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DUMMY-PLUG>> <TELL "You leave the dummy plug in its place. Brass contact points are blank. The little sleeve says it holds a place when the line has to be kept clear." CR>)>>

<ROUTINE MS-ROOF-BRACE-F ()
 <COND (<VERB? EXAMINE> <TELL "The new part is lighter. The old part is larger than it need have been, originally keen to show its work." CR>)
       (<VERB? KNOCK> <TELL "The new part answers first; the old one answers a little later. Because both are there neither has to carry the whole roof." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ROOF-BRACE>> <TELL "You leave the roof brace in its place. The new part is lighter. The old part is larger than it need have been, originally keen to show its work." CR>)>>

<ROUTINE MS-SLOTTED-JOURNAL-F ()
 <COND (<VERB? EXAMINE> <TELL "Its last pages offer one column for what was checked and no column for whom it was checked on." CR>)
       (<VERB? READ> <TELL "“Leave the sight shutter open. Dim the lamp before you lower the watch flag. Do not list the people who chose to stay.”" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SLOTTED-JOURNAL>> <TELL "You leave the slotted journal in its place. Its last pages offer one column for what was checked and no column for whom it was checked on." CR>)>>

<ROUTINE MS-WATCH-FLAG-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-ROOF-DONE <TELL "On the dim side of the roof, the old sight line stays open. A person can wait without being watched." CR>) (T <TELL "Lowering it ends the watch without drawing attention. The sideline is not yet visible and the lamp is still bright." CR>)>)
       (<VERB? LOWER>
        <COND (<NOT <AND ,MS-ROOF-DIM ,MS-ROOF-SIGHT>> <TELL "The flag stays raised. The sideline is hidden and the light from the hood still reaches the far stairs." CR>)
              (,MS-ROOF-DONE <TELL "On the dim side of the roof, the old sight line stays open. A person can wait without being watched." CR>)
              (T <SETG MS-ROOF-DONE T> <SCORE-UPD 5> <TELL "The watch flag slips out of sight. Anybody who was waiting without wanting the city to know can stay a little longer." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WATCH-FLAG>> <TELL "You leave the watch flag in its place. Lowering it ends the watch without drawing attention. The sideline is not yet visible and the lamp is still bright." CR>)>>

<ROUTINE MS-PAINTED-BASELINE-F ()
 <COND (<VERB? EXAMINE> <TELL "The paint stops where it would have met a little peg for a flag." CR>)
       (<VERB? RUB> <TELL "A thumb rubbed all the way along it comes back clean. It was left to mark a place, not to call anybody to it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PAINTED-BASELINE>> <TELL "You leave the painted baseline in its place. The paint stops where it would have met a little peg for a flag." CR>)>>

<ROUTINE MS-DISTRICT-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,QUIET-HALL>
        <CHOICE "museum.annex.entry.3" "Explore Dome Foot" "north" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.entry.6" "Explore Night Stair" "west" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,DEAD-LETTERS>
        <CHOICE "museum.annex.entry.2" "Explore Accession Walk" "east" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.entry.4" "Explore Worker's Gate" "north" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,ADMISSIONS>
        <CHOICE "museum.annex.entry.1" "Explore Register Landing" "up" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.entry.5" "Explore Night Entrance" "south" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-REGISTER-LANDING>
        <CHOICE "museum.annex.1.1.inspect" "Examine the register rack" "examine register rack" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.1.try" "Search the register rack" "search register rack" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.1.east" "Go east to Inspector's Bench" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.1.south" "Go south to Seal Booth" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.1.down" "Go down to Admissions" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-INSPECTORS-BENCH>
        <CHOICE "museum.annex.1.2.inspect" "Examine the dummy seal" "examine dummy seal" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.2.try" "Rub the dummy seal" "rub dummy seal" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.2.west" "Go west to Register Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.2.east" "Go east to Registry Cage" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.2.south" "Go south to Lead Locker" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-REGISTRY-CAGE>
        <CHOICE "museum.annex.1.3.inspect" "Examine the hinged grille" "examine hinged grille" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.3.try" "Open the hinged grille" "open hinged grille" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.3.west" "Go west to Inspector's Bench" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.3.east" "Go east to Winding Gallery" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.3.south" "Go south to Circuit Bay" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WINDING-GALLERY>
        <CHOICE "museum.annex.1.4.inspect" "Examine the drum brake" "examine drum brake" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.4.try" "Lower the drum brake" "lower drum brake" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.4.west" "Go west to Registry Cage" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.4.south" "Go south to Comparison Cell" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SEAL-BOOTH>
        <CHOICE "museum.annex.1.5.inspect" "Examine the wax slip" "examine wax slip" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.5.try" "Read the wax slip" "read wax slip" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.5.north" "Go north to Register Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.5.east" "Go east to Lead Locker" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.5.south" "Go south to Cork Corridor" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LEAD-LOCKER>
        <COND (<OR <HELD? ,MS-PRACTICE-LEAD> <IN? ,MS-PRACTICE-LEAD ,HERE>> <CHOICE "museum.annex.1.6.inspect" "Examine the practice lead" "examine practice lead" ,CHOICE-INVESTIGATE 76> <CHOICE "museum.annex.1.6.try" "Rub the practice lead" "rub practice lead" ,CHOICE-INTERACT 73> <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <CHOICE "museum.annex.1.6.take" "Carry the practice lead" "take practice lead" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "museum.annex.1.6.north" "Go north to Inspector's Bench" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.west" "Go west to Seal Booth" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.east" "Go east to Circuit Bay" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.south" "Go south to Tone Fold" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY>
        <CHOICE "museum.annex.1.7.inspect" "Examine the return socket" "examine return socket" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.7.try" "Listen to the return socket" "listen to return socket" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,MS-PRACTICE-LEAD> <NOT ,MS-RETURN-LOOP>> <CHOICE "museum.annex.1.7.return-loop" "Put practice lead in return socket" "put practice lead in return socket" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.7.north" "Go north to Registry Cage" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.west" "Go west to Lead Locker" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.east" "Go east to Comparison Cell" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.south" "Go south to Clerk's Balcony" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COMPARISON-CELL>
        <CHOICE "museum.annex.1.8.inspect" "Examine the parity glass" "examine parity glass" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.8.try" "Turn the parity glass" "turn parity glass" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.8.north" "Go north to Winding Gallery" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.8.west" "Go west to Circuit Bay" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CORK-CORRIDOR>
        <CHOICE "museum.annex.1.9.inspect" "Examine the cork panel" "examine cork panel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.9.try" "Knock on the cork panel" "knock on cork panel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.9.north" "Go north to Seal Booth" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.9.east" "Go east to Tone Fold" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TONE-FOLD>
        <CHOICE "museum.annex.1.10.inspect" "Examine the verification bell" "examine verification bell" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.10.try" "Listen to the verification bell" "listen to verification bell" ,CHOICE-INTERACT 73>
        <COND (<AND ,MS-RETURN-LOOP <NOT ,MS-RETURN-DONE>> <CHOICE "museum.annex.1.10.return-done" "Knock on verification bell" "knock on verification bell" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.10.north" "Go north to Lead Locker" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.10.west" "Go west to Cork Corridor" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.10.east" "Go east to Clerk's Balcony" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CLERKS-BALCONY>
        <CHOICE "museum.annex.1.11.inspect" "Examine the empty inscriber" "examine empty inscriber" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.11.try" "Search the empty inscriber" "search empty inscriber" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.11.north" "Go north to Circuit Bay" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.11.west" "Go west to Tone Fold" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.1.11.up" "Go up to Grey Stairs" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-ACCESSION-WALK>
        <CHOICE "museum.annex.2.1.inspect" "Examine the transfer wrapper" "examine transfer wrapper" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.1.try" "Read the transfer wrapper" "read transfer wrapper" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.1.east" "Go east to Packing Bench" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.1.south" "Go south to Lacquer Room" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.1.west" "Go west to Dead Letters" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PACKING-BENCH>
        <CHOICE "museum.annex.2.2.inspect" "Examine the foam cradle" "examine foam cradle" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.2.try" "Press the foam cradle" "press foam cradle" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.2.west" "Go west to Accession Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.2.east" "Go east to Cabinet of Lists" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.2.south" "Go south to Label Dryer" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LACQUER-ROOM>
        <CHOICE "museum.annex.2.3.inspect" "Examine the lacquer brush" "examine lacquer brush" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.3.try" "Smell the lacquer brush" "smell lacquer brush" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.3.north" "Go north to Accession Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.3.east" "Go east to Label Dryer" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.3.south" "Go south to Number Bed" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CABINET-OF-LISTS>
        <CHOICE "museum.annex.2.4.inspect" "Examine the disposal list" "examine disposal list" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-STORE-CHECK>> <CHOICE "museum.annex.2.4.store-check" "Read disposal list" "read disposal list" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.2.4.west" "Go west to Packing Bench" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.4.south" "Go south to Glass Cupboard" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LABEL-DRYER>
        <CHOICE "museum.annex.2.5.inspect" "Examine the peeling strip" "examine peeling strip" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.5.try" "Pull the peeling strip" "pull peeling strip" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.5.north" "Go north to Packing Bench" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.5.west" "Go west to Lacquer Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.5.east" "Go east to Glass Cupboard" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.5.south" "Go south to Mask Bench" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-NUMBER-BED>
        <CHOICE "museum.annex.2.6.inspect" "Examine the impression tray" "examine impression tray" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.6.try" "Look in the impression tray" "look in impression tray" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.6.north" "Go north to Lacquer Room" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.6.east" "Go east to Mask Bench" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-GLASS-CUPBOARD>
        <CHOICE "museum.annex.2.7.inspect" "Examine the blank block" "examine blank block" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.7.try" "Rub the blank block" "rub blank block" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.7.north" "Go north to Cabinet of Lists" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.7.west" "Go west to Label Dryer" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.7.south" "Go south to Red Stamp Room" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.7.east" "Go east to Cold Store" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-MASK-BENCH>
        <CHOICE "museum.annex.2.8.inspect" "Examine the mask frame" "examine mask frame" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-STORE-MASK>> <CHOICE "museum.annex.2.8.store-mask" "Lower mask frame" "lower mask frame" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.2.8.north" "Go north to Label Dryer" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.8.west" "Go west to Number Bed" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.8.east" "Go east to Red Stamp Room" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-RED-STAMP-ROOM>
        <CHOICE "museum.annex.2.9.inspect" "Examine the expiry lever" "examine expiry lever" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,MS-STORE-CHECK ,MS-STORE-MASK> <NOT ,MS-STORE-DONE>> <CHOICE "museum.annex.2.9.store-done" "Pull expiry lever" "pull expiry lever" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.2.9.north" "Go north to Glass Cupboard" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.9.west" "Go west to Mask Bench" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.9.east" "Go east to Shelving Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SHELVING-TURN>
        <CHOICE "museum.annex.2.10.inspect" "Examine the two-way shelf" "examine two-way shelf" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.10.try" "Push the two-way shelf" "push two-way shelf" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.10.west" "Go west to Red Stamp Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.10.north" "Go north to Cold Store" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COLD-STORE>
        <CHOICE "museum.annex.2.11.inspect" "Examine the thermometer bulb" "examine thermometer bulb" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.11.try" "Touch the thermometer bulb" "touch thermometer bulb" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.11.south" "Go south to Shelving Turn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.11.west" "Go west to Glass Cupboard" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-STORE-DONE <CHOICE "museum.annex.2.11.up" "Go up to Off-duty Room" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-DOME-FOOT>
        <CHOICE "museum.annex.3.1.inspect" "Examine the speaker skirt" "examine speaker skirt" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.1.try" "Listen to the speaker skirt" "listen to speaker skirt" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.1.east" "Go east to Public Steps" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.1.south" "Go south to Quiet Hall" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PUBLIC-STEPS>
        <CHOICE "museum.annex.3.2.inspect" "Examine the broadcast diagram" "examine broadcast diagram" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.2.try" "Read the broadcast diagram" "read broadcast diagram" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.2.west" "Go west to Dome Foot" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.2.east" "Go east to Pillar Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.2.south" "Go south to Blind Horn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PILLAR-TURN>
        <CHOICE "museum.annex.3.3.inspect" "Examine the echo collar" "examine echo collar" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.3.try" "Turn the echo collar" "turn echo collar" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.3.west" "Go west to Public Steps" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.3.east" "Go east to Sound Cage" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SOUND-CAGE>
        <CHOICE "museum.annex.3.4.inspect" "Examine the dry reed" "examine dry reed" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,MS-DOME-FEED <NOT ,MS-DOME-REED>> <CHOICE "museum.annex.3.4.dome-reed" "Knock on dry reed" "knock on dry reed" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.4.west" "Go west to Pillar Turn" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.4.south" "Go south to Speaker Store" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SPEAKER-STORE>
        <CHOICE "museum.annex.3.5.inspect" "Examine the cloth speaker" "examine cloth speaker" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.5.try" "Rub the cloth speaker" "rub cloth speaker" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.5.north" "Go north to Sound Cage" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.5.west" "Go west to Wire Stair" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WIRE-STAIR>
        <CHOICE "museum.annex.3.6.inspect" "Examine the feed switch" "examine feed switch" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-DOME-FEED>> <CHOICE "museum.annex.3.6.dome-feed" "Lower feed switch" "lower feed switch" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.6.east" "Go east to Speaker Store" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.6.west" "Go west to Blind Horn" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-BLIND-HORN>
        <CHOICE "museum.annex.3.7.inspect" "Examine the muted horn" "examine muted horn" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.7.try" "Listen to the muted horn" "listen to muted horn" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.7.east" "Go east to Wire Stair" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.7.north" "Go north to Public Steps" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.7.south" "Go south to Visitor Rail" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-VISITOR-RAIL>
        <CHOICE "museum.annex.3.8.inspect" "Examine the thick strap" "examine thick strap" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.8.try" "Pull the thick strap" "pull thick strap" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.8.north" "Go north to Blind Horn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.8.west" "Go west to Test Gallery" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.8.south" "Go south to Far Dais" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TEST-GALLERY>
        <CHOICE "museum.annex.3.9.inspect" "Examine the isolation stud" "examine isolation stud" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,MS-DOME-FEED ,MS-DOME-REED> <NOT ,MS-DOME-DONE>> <CHOICE "museum.annex.3.9.dome-done" "Press isolation stud" "press isolation stud" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.9.east" "Go east to Visitor Rail" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.9.south" "Go south to Dome Sill" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-DOME-SILL>
        <CHOICE "museum.annex.3.10.inspect" "Examine the silence counter" "examine silence counter" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.10.try" "Read the silence counter" "read silence counter" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.10.north" "Go north to Test Gallery" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.10.east" "Go east to Far Dais" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-FAR-DAIS>
        <CHOICE "museum.annex.3.11.inspect" "Examine the test scorecard" "examine test scorecard" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.11.try" "Look under the test scorecard" "look under test scorecard" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.11.west" "Go west to Dome Sill" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.11.north" "Go north to Visitor Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.3.11.up" "Go up to Sky Court" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-WORKERS-GATE>
        <CHOICE "museum.annex.4.1.inspect" "Examine the enamel badge" "examine enamel badge" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.1.try" "Read the enamel badge" "read enamel badge" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.1.north" "Go north to Cutting Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.1.west" "Go west to Tuning Corner" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.1.south" "Go south to Dead Letters" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CUTTING-SHELF>
        <CHOICE "museum.annex.4.2.inspect" "Examine the cutting jig" "examine cutting jig" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.2.try" "Push the cutting jig" "push cutting jig" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.2.south" "Go south to Worker's Gate" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.2.north" "Go north to Perforation Bridge" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.2.west" "Go west to Finisher's Shop" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TUNING-CORNER>
        <CHOICE "museum.annex.4.3.inspect" "Examine the tuning fork" "examine tuning fork" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.3.try" "Listen to the tuning fork" "listen to tuning fork" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.3.east" "Go east to Worker's Gate" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.3.north" "Go north to Finisher's Shop" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PERFORATION-BRIDGE>
        <CHOICE "museum.annex.4.4.inspect" "Examine the perforation screen" "examine perforation screen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.4.try" "Read the perforation screen" "read perforation screen" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.4.south" "Go south to Cutting Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.4.west" "Go west to Pattern Well" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-FINISHERS-SHOP>
        <COND (<OR <HELD? ,MS-HAND-PRISM> <IN? ,MS-HAND-PRISM ,HERE>> <CHOICE "museum.annex.4.5.inspect" "Examine the hand prism" "examine hand prism" ,CHOICE-INVESTIGATE 76> <CHOICE "museum.annex.4.5.try" "Turn the hand prism" "turn hand prism" ,CHOICE-INTERACT 73> <COND (<IN? ,MS-HAND-PRISM ,HERE> <CHOICE "museum.annex.4.5.take" "Carry the hand prism" "take hand prism" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "museum.annex.4.5.east" "Go east to Cutting Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.5.south" "Go south to Tuning Corner" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.5.north" "Go north to Pattern Well" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.5.west" "Go west to Practice Loft" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PATTERN-WELL>
        <CHOICE "museum.annex.4.6.inspect" "Examine the prism holder" "examine prism holder" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.6.try" "Touch the prism holder" "touch prism holder" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,MS-HAND-PRISM> <NOT ,MS-SHOP-GLASS>> <CHOICE "museum.annex.4.6.shop-glass" "Put hand prism in prism holder" "put hand prism in prism holder" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.4.6.east" "Go east to Perforation Bridge" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.6.south" "Go south to Finisher's Shop" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.6.north" "Go north to Token Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.6.west" "Go west to Worker's Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PRACTICE-LOFT>
        <CHOICE "museum.annex.4.7.inspect" "Examine the training card" "examine training card" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.7.try" "Read the training card" "read training card" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.7.east" "Go east to Finisher's Shop" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.7.north" "Go north to Worker's Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TOKEN-SHELF>
        <CHOICE "museum.annex.4.8.inspect" "Examine the carbon pad" "examine carbon pad" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.8.try" "Look under the carbon pad" "look under carbon pad" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.8.south" "Go south to Pattern Well" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.8.west" "Go west to Output Table" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WORKERS-LANDING>
        <CHOICE "museum.annex.4.9.inspect" "Examine the nameplate tray" "examine nameplate tray" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.9.try" "Search the nameplate tray" "search nameplate tray" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.9.east" "Go east to Pattern Well" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.9.south" "Go south to Practice Loft" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.9.north" "Go north to Output Table" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-OUTPUT-TABLE>
        <CHOICE "museum.annex.4.10.inspect" "Examine the release catch" "examine release catch" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,MS-SHOP-GLASS <NOT ,MS-SHOP-DONE>> <CHOICE "museum.annex.4.10.shop-done" "Pull release catch" "pull release catch" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.4.10.east" "Go east to Token Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.10.south" "Go south to Worker's Landing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.10.west" "Go west to Grey Stairs" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-GREY-STAIRS>
        <CHOICE "museum.annex.4.11.inspect" "Examine the work apron" "examine work apron" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.11.try" "Rub the work apron" "rub work apron" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.11.east" "Go east to Output Table" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.4.11.down" "Go down to Clerk's Balcony" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-NIGHT-ENTRANCE>
        <CHOICE "museum.annex.5.1.inspect" "Examine the timetable sleeve" "examine timetable sleeve" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.1.try" "Read the timetable sleeve" "read timetable sleeve" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.1.east" "Go east to Parcel Walk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.1.north" "Go north to Admissions" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PARCEL-WALK>
        <CHOICE "museum.annex.5.2.inspect" "Examine the parcel scale" "examine parcel scale" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.2.try" "Press the parcel scale" "press parcel scale" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.2.west" "Go west to Night Entrance" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.2.east" "Go east to Sorting Steps" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.2.south" "Go south to Waiting Room" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SORTING-STEPS>
        <CHOICE "museum.annex.5.3.inspect" "Examine the sorting tray" "examine sorting tray" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.3.try" "Search the sorting tray" "search sorting tray" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.3.west" "Go west to Parcel Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.3.south" "Go south to Coach Alcove" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COACH-ALCOVE>
        <CHOICE "museum.annex.5.4.inspect" "Examine the window shade" "examine window shade" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.4.try" "Lower the window shade" "lower window shade" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.4.north" "Go north to Sorting Steps" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.4.east" "Go east to Transit Clock" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.4.south" "Go south to Quiet Crossing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TRANSIT-CLOCK>
        <CHOICE "museum.annex.5.5.inspect" "Examine the arrival dial" "examine arrival dial" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-TRANSIT-DIAL>> <CHOICE "museum.annex.5.5.transit-dial" "Turn arrival dial" "turn arrival dial" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.5.5.west" "Go west to Coach Alcove" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.5.south" "Go south to Late Desk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LATE-DESK>
        <CHOICE "museum.annex.5.6.inspect" "Examine the delay ticket" "examine delay ticket" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.6.try" "Read the delay ticket" "read delay ticket" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.6.north" "Go north to Transit Clock" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.6.west" "Go west to Quiet Crossing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-QUIET-CROSSING>
        <CHOICE "museum.annex.5.7.inspect" "Examine the crossing mat" "examine crossing mat" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.7.try" "Rub the crossing mat" "rub crossing mat" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.7.east" "Go east to Late Desk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.7.north" "Go north to Coach Alcove" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.7.west" "Go west to Hall of Places" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-HALL-OF-PLACES>
        <CHOICE "museum.annex.5.8.inspect" "Examine the route map" "examine route map" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.8.try" "Read the route map" "read route map" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.8.east" "Go east to Quiet Crossing" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.8.north" "Go north to Waiting Room" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.8.west" "Go west to Off-duty Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WAITING-ROOM>
        <CHOICE "museum.annex.5.9.inspect" "Examine the seat catch" "examine seat catch" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.9.try" "Raise the seat catch" "raise seat catch" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.9.south" "Go south to Hall of Places" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.9.west" "Go west to Last Platform" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.9.north" "Go north to Parcel Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LAST-PLATFORM>
        <CHOICE "museum.annex.5.10.inspect" "Examine the dispatch shutter" "examine dispatch shutter" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,MS-TRANSIT-DIAL <NOT ,MS-TRANSIT-DONE>> <CHOICE "museum.annex.5.10.transit-done" "Open dispatch shutter" "open dispatch shutter" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.5.10.east" "Go east to Waiting Room" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.10.south" "Go south to Off-duty Room" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-OFF-DUTY-ROOM>
        <CHOICE "museum.annex.5.11.inspect" "Examine the staff mug" "examine staff mug" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.11.try" "Smell the staff mug" "smell staff mug" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.11.north" "Go north to Last Platform" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.11.east" "Go east to Hall of Places" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-STORE-DONE <CHOICE "museum.annex.5.11.down" "Go down to Cold Store" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-NIGHT-STAIR>
        <CHOICE "museum.annex.6.1.inspect" "Examine the night rail" "examine night rail" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.1.try" "Touch the night rail" "touch night rail" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.1.south" "Go south to Lamp Nook" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.1.east" "Go east to Quiet Hall" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LAMP-NOOK>
        <CHOICE "museum.annex.6.2.inspect" "Examine the lamp hood" "examine lamp hood" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-ROOF-DIM>> <CHOICE "museum.annex.6.2.roof-dim" "Close lamp hood" "close lamp hood" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.6.2.north" "Go north to Night Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.2.east" "Go east to Roof Cell" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.2.south" "Go south to Cable Rest" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-ROOF-CELL>
        <CHOICE "museum.annex.6.3.inspect" "Examine the weather glass" "examine weather glass" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.3.try" "Rub the weather glass" "rub weather glass" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.3.west" "Go west to Lamp Nook" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.3.east" "Go east to Sideline Walk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SIDELINE-WALK>
        <CHOICE "museum.annex.6.4.inspect" "Examine the sight shutter" "examine sight shutter" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-ROOF-SIGHT>> <CHOICE "museum.annex.6.4.roof-sight" "Open sight shutter" "open sight shutter" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.6.4.west" "Go west to Roof Cell" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.4.south" "Go south to Rooftop Bowl" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-ROOFTOP-BOWL>
        <CHOICE "museum.annex.6.5.inspect" "Examine the copper catch" "examine copper catch" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.5.try" "Listen to the copper catch" "listen to copper catch" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.5.north" "Go north to Sideline Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.5.west" "Go west to Unsent Window" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.5.south" "Go south to Watchman's Turn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-UNSENT-WINDOW>
        <CHOICE "museum.annex.6.6.inspect" "Examine the window blank" "examine window blank" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.6.try" "Push the window blank" "push window blank" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.6.east" "Go east to Rooftop Bowl" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.6.west" "Go west to Cable Rest" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CABLE-REST>
        <CHOICE "museum.annex.6.7.inspect" "Examine the dummy plug" "examine dummy plug" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.7.try" "Pull the dummy plug" "pull dummy plug" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.7.east" "Go east to Unsent Window" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.7.north" "Go north to Lamp Nook" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.7.south" "Go south to Cold Roof" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COLD-ROOF>
        <CHOICE "museum.annex.6.8.inspect" "Examine the roof brace" "examine roof brace" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.8.try" "Knock on the roof brace" "knock on roof brace" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.8.north" "Go north to Cable Rest" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.8.east" "Go east to Watchkeeper's Seat" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WATCHKEEPERS-SEAT>
        <CHOICE "museum.annex.6.9.inspect" "Examine the slotted journal" "examine slotted journal" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.9.try" "Read the slotted journal" "read slotted journal" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.9.west" "Go west to Cold Roof" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.9.east" "Go east to Watchman's Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WATCHMANS-TURN>
        <CHOICE "museum.annex.6.10.inspect" "Examine the watch flag" "examine watch flag" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,MS-ROOF-DIM ,MS-ROOF-SIGHT> <NOT ,MS-ROOF-DONE>> <CHOICE "museum.annex.6.10.roof-done" "Lower watch flag" "lower watch flag" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.6.10.west" "Go west to Watchkeeper's Seat" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.10.north" "Go north to Rooftop Bowl" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.10.south" "Go south to Sky Court" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SKY-COURT>
        <CHOICE "museum.annex.6.11.inspect" "Examine the painted baseline" "examine painted baseline" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.11.try" "Rub the painted baseline" "rub painted baseline" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.11.north" "Go north to Watchman's Turn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.6.11.down" "Go down to Far Dais" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

<ROUTINE MS-DISTRICT-LISTEN ()
 <COND
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY> <PERFORM ,V?LISTEN ,MS-RETURN-SOCKET>)
       (<EQUAL? ,HERE ,MS-TONE-FOLD> <PERFORM ,V?LISTEN ,MS-VERIFICATION-BELL>)
       (<EQUAL? ,HERE ,MS-DOME-FOOT> <PERFORM ,V?LISTEN ,MS-SPEAKER-SKIRT>)
       (<EQUAL? ,HERE ,MS-BLIND-HORN> <PERFORM ,V?LISTEN ,MS-MUTED-HORN>)
       (<EQUAL? ,HERE ,MS-TUNING-CORNER> <PERFORM ,V?LISTEN ,MS-TUNING-FORK>)
       (<EQUAL? ,HERE ,MS-ROOFTOP-BOWL> <PERFORM ,V?LISTEN ,MS-COPPER-CATCH>)
       (T <TELL "Nothing here is on the public feed. You can hear only the room you are in." CR>)>>

;"Reader actions."

<ROUTINE SUGGEST-ACTIONS ()
 <MS-DISTRICT-CHOICES>
 <COND (<IN? ,MESSAGE-SPOOL ,HERE>
  <CHOICE "museum.take-spool" "Take the spool marked for review" "take spool" ,CHOICE-PROGRESS 95>)>
 <COND (<OR <IN? ,MESSAGE-SPOOL ,HERE> <IN? ,MESSAGE-SPOOL ,WINNER> <AND <EQUAL? ,HERE ,SIGNAL-BOOTH> <IN? ,MESSAGE-SPOOL ,READING-BASIN>>>
  <CHOICE "museum.spool" "Look closely at the edge of the spool" "examine spool" ,CHOICE-INVESTIGATE 75>)>
 <COND (<EQUAL? ,HERE ,ADMISSIONS>
  <CHOICE "museum.plaque" "Read what the caretaker left on the plaque" "read plaque" ,CHOICE-INVESTIGATE 95>
  <CHOICE "museum.letters" "Walk to Dead Letters" "east" ,CHOICE-PROGRESS 90>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "museum.quiet" "Step into the Quiet Hall" "west" ,CHOICE-INVESTIGATE 80>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "museum.booth" "Walk to the signal booth" "north" ,CHOICE-PROGRESS 85>
  <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,DEAD-LETTERS>
   <CHOICE "museum.glass" "Tap the glass and listen" "knock on cases" ,CHOICE-INVESTIGATE 65>
   <CHOICE "museum.lens" "Look through the inspection lens" "examine lens" ,CHOICE-INVESTIGATE 90>
   <COND (<NOT ,LENS-READ>
    <CHOICE "museum.turn-lens" "Tilt the brass lens toward the light" "tilt lens" ,CHOICE-PROGRESS 100>)>
   <CHOICE "museum.letters-back" "Return to admissions" "west" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,QUIET-HALL>
   <CHOICE "museum.bench" "Look at the marks on the bench" "examine bench" ,CHOICE-INVESTIGATE 80>
   <CHOICE "museum.sit" "Sit down and listen to the quiet" "sit on bench" ,CHOICE-INVESTIGATE 70>
   <CHOICE "museum.diagram" "Study where the old wires go" "read diagram" ,CHOICE-INVESTIGATE 95>
   <CHOICE "museum.quiet-back" "Return to admissions" "east" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SIGNAL-BOOTH>
   <CHOICE "museum.basin" "Examine the reading basin" "examine basin" ,CHOICE-INVESTIGATE 80>
   <CHOICE "museum.check-return" "Find out who would receive a reply" "examine return key" ,CHOICE-INVESTIGATE 82>
   <CHOICE "museum.check-memorial" "Find out what the memorial feed would send" "examine memorial key" ,CHOICE-INVESTIGATE 81>
   <COND (<IN? ,MESSAGE-SPOOL ,WINNER>
     <CHOICE "museum.load" "Set the spool into the reading basin" "put spool in basin" ,CHOICE-PROGRESS 100>)
    (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
     <CHOICE "museum.audition" "Hear the spool inside the booth" "push stud" ,CHOICE-PROGRESS 99>
     <CHOICE "museum.recover" "Lift the spool out of the basin" "take spool" ,CHOICE-INVESTIGATE 64>)>
   <COND (<ROUTE-ARMED?>
    <CHOICE "museum.reply" "Send a private acknowledgment" "push return key" ,CHOICE-PROGRESS 100>
    <CHOICE "museum.memorial" "Share the recorded minute of silence, without the voice" "push memorial key" ,CHOICE-PROGRESS 99>)>
   <CHOICE "museum.booth-back" "Return to admissions" "south" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)>>

;"Loan return. No electrical link and no effect on either booth key."

<ROUTINE MS-LOAN-IN-CUSTODY? ()
 <IN? ,MS-LOAN-CASE ,MS-CUSTODY-DRAWER>>

<ROUTINE MS-MIRA-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mira draws her thumbnail along the tape until it curls. She can explain the loan or the slip without putting the tape down." CR>
        <COND (<AND <HELD? ,MESSAGE-SPOOL> <NOT ,MS-MIRA-BENCH>>
               <TELL "The scraper stops for a moment when she sees the wooden spool in your hand. Then it goes on." CR>)>)
       (<AND <VERB? SHOW> <EQUAL? ,PRSI ,MS-MIRA>>
        <COND (<NOT <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
               <TELL "Mira keeps one finger on the tape she is lifting. “If it's not the last spool, leave it where it belongs. I’m trying to get one table empty before they come for it.”" CR>)
              (,MS-MIRA-BENCH
               <TELL "“I remember the fold,” Mira says. “I didn't say I remembered who made it.” She folds her own scrap of tape so none of the sticky side shows." CR>)
              (T <SETG MS-MIRA-BENCH T> <SCORE-UPD 5>
                 <TELL "Mira puts down her scraper and looks at the folded end without touching it. “My sister used to fold our tickets like that. Then she'd sit in the Quiet Hall with her hands flat on the bench, so I wouldn't think she was waiting for me to say something.” Mira puts her own hand flat on the table. “I kept getting up to fetch a glass of water.” She takes up her scraper again. “Don't ask me if this one was hers. I only know the fold.”" CR>)>)
       (<VERB? HELLO>
        <TELL "“Evening.” She pulls the last bit of tape up with both thumbs. “Sorry. It had forty years to get good at sticking.”" CR>)
       (<VERB? TELL>
        <COND (<AND <EQUAL? ,PRSI ,MS-RUN-CYLINDER> <HELD? ,MS-RUN-CYLINDER>>
               <COND (,MS-TRANSFER-MARKED
                      <TELL "Mira steadies the cylinder with a knuckle. Her finger stops where the chalk stops. “That's where you put your heel on the Quiet Hall stair. We laid the carpet around it so the person behind you could tell there was someone ahead.” She takes her hand away. “We didn't build it for silence all the way down.”" CR>)
                     (T <TELL "Mira leaves both hands on the table. “Those lines mean something when they all meet a flat bed. Turning it in the air won't tell you much.”" CR>)>)
              (<EQUAL? ,PRSI ,MS-LOAN-TOPIC ,MS-LOAN-CASE ,MS-EARCAP>
               <COND (<MS-LOAN-IN-CUSTODY?>
                      <TELL "Mira brushes the last grey crumbs into her palm. “It's home, then. Put a date by that, not a name.” She leaves a clear space on the table for the morning packers." CR>)
                     (T <TELL "Mira turns a scrap of tape so the sticky side won't catch your cuff. “The last loan's in the Fitting Bay. Close the case before you put it in the custody drawer. The gallery only needs to know it came back.”" CR>)>)
              (<EQUAL? ,PRSI ,MS-RETURN-SLIP>
               <TELL "“A tick for the thing. A blank for the borrower.” Mira taps the unprinted edge with a knuckle. “An empty line can be work done properly.”" CR>)
              (T <TELL "“Was it the loan you wanted, or the slip? I can tell you about either one.”" CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-WOODEN-TABLE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Old tape comes away in rolls the size of pencil shavings. Where Mira has cleaned the wood, you can see a single clear space the size of a loan case." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Four empty screw holes show the table used to be fastened to the floor. They are taking it away in the morning." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "You roll a fleck of old glue into a little ball. Mira catches it in her palm before it can fall." CR> <RTRUE>)>>

<ROUTINE MS-RETURN-SLIP-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "CUSTODY DRAWER: FIT ONE CLOSED LOAN CASE. The drawer's weight turns the public label. The borrower has no field. The small print says not to force the lid against the wall." CR>
        <RTRUE>)
       (<VERB? TAKE>
        <TELL "Mira has it clipped in place. “Leave it there for the morning packers, please.”" CR> <RTRUE>)>>

<ROUTINE MS-LOAN-CASE-F ()
 <COND (<AND <EQUAL? ,PRSO ,MS-LOAN-CASE> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<FSET? ,MS-LOAN-CASE ,OPENBIT>
               <TELL "Blue ties hold a porcelain earcap in its wool. The lid stands open." CR>)
              (T <TELL "The lid is shut. A single brass stud on the underside will bear against the drawer. Nothing on the outside names the borrower." CR>)>)
       (<AND <EQUAL? ,PRSI ,MS-LOAN-CASE> <VERB? PUT PUT-ON>>
        <TELL "The wool is already cut for one earcap. There is no room to tuck another exhibit in without pulling its ties." CR>)
       (<AND <EQUAL? ,PRSO ,MS-LOAN-CASE> <VERB? TAKE> <MS-LOAN-IN-CUSTODY?>>
        <COND (<ITAKE>
               <TELL "You lift the loan case clear. Behind the wall a light spring ticks as the public label turns back." CR>)
              (T <RTRUE>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-EARCAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The rim has a shallow crescent where it was held against an ear. The porcelain underneath is still cold enough to take the mark of your breath." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The blue ties are soft at the folds. Someone has taken this apart often enough to know exactly how to put it back." CR>)
       (<VERB? TAKE>
        <TELL "The ties won't come away without cutting them. You can take the whole case without disturbing what somebody entrusted to it." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-CUSTODY-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,MS-LOAN-CASE> <VERB? OPEN>>
        <TELL "The wall leaves no room for the lid to swing." CR>
        <RTRUE>)>>

<ROUTINE MS-CUSTODY-DRAWER-F ()
 <COND (<AND <EQUAL? ,PRSI ,MS-CUSTODY-DRAWER> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-LOAN-CASE>>
               <TELL "The shaped rest will seat only the loan case. You keep hold of what you brought." CR>)
              (<NOT <HELD? ,MS-LOAN-CASE>>
               <TELL "The shaped rest is empty. The loan case is not in your hands." CR>)
              (<FSET? ,MS-LOAN-CASE ,OPENBIT>
               <TELL "The open lid catches against the wall." CR>)
              (T <MOVE ,MS-LOAN-CASE ,MS-CUSTODY-DRAWER>
                 <TELL "The stud settles on the narrow rest. The little spring leaves its stop; you hear a plate turn on the other side of the wall." CR>)>)
       (<AND <EQUAL? ,PRSO ,MS-CUSTODY-DRAWER> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<MS-LOAN-IN-CUSTODY?>
               <TELL "The closed case sits in the drawer. Its brass stud bears down on the rest, and its handle is still within reach." CR>)
              (T <TELL "The rest is empty. It has a notch for the stud on the hinged loan case. Its linkage disappears through the wall toward the Public Niche." CR>)>)
       (<VERB? OPEN CLOSE PUSH MOVE>
        <TELL "The drawer doesn't slide. Its narrow rest tips under the right case and springs back when you lift the case out." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-PUBLIC-NICHE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "An earcap left a pale oval on the display felt. The label reads ">
        <COND (<MS-LOAN-IN-CUSTODY?> <TELL "RETURNED.">)
              (T <TELL "DUE BACK.">)>
        <TELL " West is the back of the wall at the Return Lock; the Fitting Bay is south." CR>
        <RTRUE>)>>

<ROUTINE MS-CUSTODY-LABEL-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<MS-LOAN-IN-CUSTODY?>
               <TELL "RETURNED. You can tell the loan came back without knowing whose hand brought it. The display is deliberately empty." CR>)
              (T <TELL "DUE BACK. No name and no address. Even without its loan the old display has exactly one job to do." CR>)>)
       (<VERB? PUSH MOVE SPIN>
        <TELL "The plate is captive on its spring. It won't be made to say RETURNED by someone on this side of the wall." CR>)
       (T <RFALSE>)>
 <RTRUE>>

;"Transfer run. A single cylinder can fall into either catch or be reloaded."

<GLOBAL MS-RUN-IN-FLIGHT <>>
<GLOBAL MS-DIVERT-WEST T>
<GLOBAL MS-TRANSFER-MARKED <>>

<ROUTINE MS-GRILLE-LANDING-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Light from the Quiet Hall stripes the transfer grille. ">
        <COND (<IN? ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>
               <TELL "A beech cylinder stands behind the bars. ">)
              (,MS-RUN-IN-FLIGHT <TELL "The ledge is still trembling. Something is in the run. ">)
              (T <TELL "There is nothing on the sprung ledge. ">)>
        <TELL "The Quiet Hall is up; the shaft goes east to Yoke Floor." CR> <RTRUE>)>>

<ROUTINE MS-TRANSFER-GRILLE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <TELL "The bars are close enough to catch the thick part of a thumb. Along the far wall a shaft leads east to the hand winch." CR> <RTRUE>)
       (<VERB? OPEN MOVE PUSH>
        <TELL "The iron is fixed to the wall. The ledge drops from the other side of the shaft." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,MS-RUN-IN-FLIGHT <TELL "A soft ticking goes away from you, down the rails." CR>)
              (T <TELL "You can hear your own breathing between the bars." CR>)>
        <RTRUE>)>>

<ROUTINE MS-HAND-WINCH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The handle goes half a turn before it lowers the ledge into the old transfer run. A worn arrow reads FORK BELOW." CR> <RTRUE>)
       (<VERB? TURN SPIN MOVE>
        <COND (,MS-RUN-IN-FLIGHT
               <TELL "The handle moves under your hand. Another turn would only pull against the moving load." CR>)
              (<NOT <IN? ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>>
               <TELL "A loose turn gives the shaft nothing to lower. Put a cylinder in the return slot to try again." CR>)
              (T <REMOVE ,MS-RUN-CYLINDER>
                 <SETG MS-RUN-IN-FLIGHT T>
                 <ENABLE <QUEUE I-MS-TRANSFER-RUN 5>>
                 <TELL "You lean on the handle. The ledge drops; a wooden edge ticks over the first joint and heads down toward the fork." CR>)>
        <RTRUE>)>>

<ROUTINE MS-RELOAD-SLOT-F ()
 <COND (<AND <EQUAL? ,PRSI ,MS-RELOAD-SLOT> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-RUN-CYLINDER>>
               <TELL "That cannot roll through the slot. Keep hold of it." CR>)
              (T <MOVE ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>
                 <TELL "The cylinder rolls just out of reach and knocks once against the sprung ledge behind the grille." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <TELL "The mouth is a little wider than the transfer cylinder. It leads west and slightly down to the sprung ledge." CR> <RTRUE>)>>

<ROUTINE MS-FORK-LANDING-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A bronze fork tips one rail down and the other up. The current lip points ">
        <COND (,MS-DIVERT-WEST <TELL "west into the padded felt pocket. ">)
              (T <TELL "east over the wire basket. ">)>
        <TELL "Yoke Floor is up to the north. Follow the west branch to Felt Catch or the east one to Dry Basket." CR> <RTRUE>)>>

<ROUTINE MS-FORK-POINT-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Its short handle is polished at both stops. Turning it changes which rail an arriving cylinder will find first." CR> <RTRUE>)
       (<VERB? TURN SPIN MOVE>
        <COND (,MS-DIVERT-WEST
               <SETG MS-DIVERT-WEST <>>
               <TELL "The bronze point slips east. The next thing down the run will fall into the wire basket." CR>)
              (T <SETG MS-DIVERT-WEST T>
                 <TELL "The bronze point slips west. The felt pocket will take the next thing down." CR>)>
        <RTRUE>)
       (<VERB? LISTEN>
        <COND (,MS-RUN-IN-FLIGHT <TELL "The ticking is coming closer. It has not split off to either catch yet." CR>)
              (T <TELL "Both rails are still." CR>)>
        <RTRUE>)>>

<ROUTINE I-MS-TRANSFER-RUN ()
 <COND (<NOT ,MS-RUN-IN-FLIGHT> <RFALSE>)>
 <SETG MS-RUN-IN-FLIGHT <>>
 <COND (,MS-DIVERT-WEST
        <MOVE ,MS-RUN-CYLINDER ,MS-FELT-POCKET>
        <COND (<EQUAL? ,HERE ,MS-FELT-CATCH>
               <TELL CR "The felt takes the cylinder without a knock. The bottom of the pocket comes down like a hand opening." CR> <RTRUE>)
              (<EQUAL? ,HERE ,MS-FORK-LANDING>
               <TELL CR "One last tick follows the western rail. Then your own footsteps are the only thing making any sound." CR> <RTRUE>)>)
       (T <MOVE ,MS-RUN-CYLINDER ,MS-WIRE-BASKET>
          <COND (<EQUAL? ,HERE ,MS-DRY-BASKET>
                 <TELL CR "Clink. The cylinder jumps once in the wire basket and settles broad side down." CR> <RTRUE>)
                (<EQUAL? ,HERE ,MS-FORK-LANDING>
                 <TELL CR "The eastern rail sings once. Metal answers it from the basket end." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE MS-RUN-CATCH-F ()
 <COND (<AND <VERB? EXAMINE SEARCH LOOK-INSIDE>
             <EQUAL? ,PRSO ,MS-FELT-POCKET ,MS-WIRE-BASKET>>
        <COND (<IN? ,MS-RUN-CYLINDER ,PRSO>
               <TELL "The transfer cylinder has landed here. Its worn rings are close enough to take now." CR>)
              (T <TELL "This catch is empty. The fork sends a load down just one rail at a time." CR>)>
        <RTRUE>)>>

<ROUTINE MS-RUN-CYLINDER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MS-RUN-CYLINDER>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>
               <TELL "Behind the bars you can make out a seam and two raised rings. There is not enough room to fit a hand in." CR>)
              (,MS-TRANSFER-MARKED
               <TELL "Chalk clings to the two raised rings. A third line is cut shorter: the mark you saw appear on the pattern bed." CR>)
              (T <TELL "Two raised rings run all the way round, and one cut stops partway. It fits a pattern bed, not the old relay." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN MOVE RUB>
        <COND (<IN? ,MS-RUN-CYLINDER ,MS-PATTERN-BED> <MS-ROLL-PATTERN>)
              (<HELD? ,MS-RUN-CYLINDER>
               <TELL "The rings turn in your hands without leaving a mark. You would need a flat, chalked bed to see how far each line goes." CR>)
              (T <TELL "It wobbles on one ring. The floor is too rough to take a pattern." CR>)>
        <RTRUE>)>>

<ROUTINE MS-PATTERN-BED-F ()
 <COND (<AND <EQUAL? ,PRSI ,MS-PATTERN-BED> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,MS-RUN-CYLINDER>
               <MOVE ,MS-RUN-CYLINDER ,MS-PATTERN-BED>
               <TELL "The rings settle between the runners. There is a little chalk left where the old paper shade kept it dry." CR>)
              (T <TELL "This bed fits one transfer cylinder. A recording spool would scrape its tape on the runners." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <COND (,MS-TRANSFER-MARKED
               <TELL "Two straight chalk lines cross the bed. The third stops at a gap wide enough for a heel. Below it someone has pencilled QUIET HALL." CR>)
              (T <TELL "The runners hold a transfer cylinder still enough to roll. Blank chalk dust lies under the paper shade." CR>)>
        <RTRUE>)>>

<ROUTINE MS-ROLL-PATTERN ()
 <COND (,MS-TRANSFER-MARKED
        <TELL "The same short third mark appears. The gap is deliberate, not a missed stroke." CR>)
       (T <SETG MS-TRANSFER-MARKED T> <SCORE-UPD 5>
          <TELL "The first two rings draw full lines. Where you expect the third, the chalk breaks before a gap wide enough for a heel. Under the runners, in pencil: QUIET HALL. Somebody made a place in the pattern for a person to step." CR>)>
 <RTRUE>>
