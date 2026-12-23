;"Story actions."

<SYNTAX TILT OBJECT = V-TILT-LENS>
<SYNONYM TILT ADJUST ANGLE>
<SYNTAX TILT OBJECT TOWARD OBJECT = V-TILT-TOWARD>
<SYNTAX TILT OBJECT TO OBJECT = V-TILT-TOWARD>
<SYNONYM TOWARD TOWARDS>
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

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,LENS-READ>
        <SHOW-HINT 1
         "Something in Dead Letters catches the light only at a certain angle."
         "The inspection lens has never been tilted toward the ceiling."
         "The marks are in the glass. They disappear when the light shines straight through it."
         "The lens moves in its brass collar. With the light at an angle, the fine scratches in the glass stand out.">)
       (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <SHOW-HINT 2
         "The wooden spool has a private address. It needs to speak."
         "The signal booth has a reading basin for playback."
         "There is a small hole through the middle of the spool."
         "The spindle in the reading basin fits the hole through the center of the spool.">)
       (<NOT ,SIGNAL-HEARD>
        <SHOW-HINT 3
         "Someone's voice is waiting on this tape."
         "The audition stud beside the basin controls playback."
         "Only one control on the panel is lit. The two sending keys are still dark."
         "The lit audition stud plays the recording into the booth. Until then, both sending keys stay dark.">)
       (<ROUTE-ARMED?>
        <SHOW-HINT 4
         "Two sending keys are lit. Neither will send her voice."
         "The return key answers one person. The memorial key shares silence with the room."
         "She left a private address. Who was meant to hear from her?"
         "The return key sends a reply to the private register. The memorial key shares silence with the hall.">)
       (T <TELL "The museum has told you everything it can tonight." CR>)>>

<GLOBAL LENS-READ <>>
<GLOBAL SIGNAL-HEARD <>>
<GLOBAL MS-AUDITION-CREDIT <>>
<GLOBAL MS-BENCH-PENDING <>>
<GLOBAL MS-BENCH-STAYED <>>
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
        (T <TELL "Looking straight through, you see the catalogue card of the empty case swim up large and clear. The spool's line says only BLANK. The brass collar sits on a loose hinge. Fine scratches on the glass rim lie in the shadow of the ceiling light." CR>)>)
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
       (<AND <VERB? TAKE> <NOT <FSET? ,MESSAGE-SPOOL ,TOUCHBIT>> <NOT <HELD? ,MESSAGE-SPOOL>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "You pick up the wooden spool. Your thumb brushes three evenly spaced cuts on its rim. There is a narrow hole through the center." CR>)> <RTRUE>)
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

<ROUTINE I-MS-BENCH-SETTLES ()
 <DISABLE <INT I-MS-BENCH-SETTLES>>
 <SETG MS-BENCH-PENDING <>>
 <COND (<OR ,MS-BENCH-STAYED <NOT <EQUAL? ,HERE ,QUIET-HALL>>> <RFALSE>)>
 <SETG MS-BENCH-STAYED T> <SCORE-UPD 5>
 <TELL CR "The next train passes under the museum. A loose board taps twice against your palm. The other hollow taps back. For once you let the whole train go by." CR> <RTRUE>>

<ROUTINE MS-LISTEN-AGAIN ()
 <COND (,MS-BENCH-STAYED
        <TELL "Both hollows share one board. A fingertip on either one sets the other humming." CR> <RTRUE>)
       (,MS-BENCH-PENDING
        <TELL "Something under the floor is getting closer. You keep your hands still." CR> <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE HALL-BENCH-F ()
 <COND (<AND <VERB? LISTEN> <MS-LISTEN-AGAIN>> <RTRUE>)
       (<VERB? EXAMINE>
  <TELL "A plain wooden bench. Two shallow hollows are worn into the seat, very close together. People seem to have sat here in pairs, shoulder to shoulder, saying nothing." CR>)
       (<VERB? RUB>
  <TELL "The wood is smooth and faintly warm, as if someone got up from it only a moment ago." CR>)
       (<VERB? LISTEN>
  <TELL "You stand still beside the bench and listen. The hall is so quiet you can hear your own heartbeat, and under it, very faintly, the relay humming in the booth." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO MUSEUM-SIT>
  <TELL "You sit in one of the two hollows. The other stays empty beside you, and the hush settles over both. ">
        <COND (,MS-MIRA-BENCH
               <COND (<NOT <OR ,MS-BENCH-STAYED ,MS-BENCH-PENDING>>
                      <SETG MS-BENCH-PENDING T>
                      <ENABLE <QUEUE I-MS-BENCH-SETTLES 3>>)>
               <TELL "You put your hands flat on the wood the way Mira described. Only then do you notice that you were about to get up. You stay a little longer." CR>)
              (,MS-AUDITION-CREDIT
               <TELL "Nothing plays here. You find yourself counting to sixty all the same." CR>)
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
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,READING-BASIN>
             <NOT <EQUAL? ,PRSO ,MESSAGE-SPOOL>>>
        <TELL "The spindle takes a spool. You keep the test lead clear of the tape head." CR> <RTRUE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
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
              (T <SETG SIGNAL-HEARD T>
                 <COND (<NOT ,MS-AUDITION-CREDIT> <SETG MS-AUDITION-CREDIT T> <SCORE-UPD 5>)>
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
       (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <TELL "The keys stay dark. The spindle in the empty basin turns without a tape." CR>)
       (<NOT ,LENS-READ>
        <TELL "The keys stay dark. The indicator flashes PUBLIC OR PRIVATE? Three cuts on the spool catch the light, like the scratches on the inspection lens." CR>)
       (T <TELL "The keys stay dark. You know what the three cuts mean now. The address register only reads them as the tape plays. The audition stud is lit." CR>)>
 <RFALSE>>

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
 <TELL "At dawn the museum closes forever. The caretaker’s last request concerns a wooden spool in Dead Letters. What should the signal booth do with it?" CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 10> 1>> "." CR>
    ,SCORE>

<ROUTINE V-TILT-TOWARD ()
 <COND (<EQUAL? ,PRSI ,MS-CEILING-LIGHT> <PERFORM ,V?TILT-LENS ,PRSO> <RTRUE>)
       (T <TELL "Only the ceiling light reaches the glass." CR>)>>

<ROUTINE V-TILT-LENS ()
 <TELL "That won't tilt. The inspection lens sits in a movable collar." CR>>

<ROUTINE V-MUSEUM-SIT ()
 <TELL "There isn't room to sit there. The Quiet Hall has a bench." CR>>

<ROUTINE V-MUSEUM-PLAY ()
 <TELL "That's not a recording you can play. The signal booth has a basin for spools." CR>>

<ROUTINE V-MUSEUM-LISTEN ()
 <COND (<EQUAL? ,HERE ,ADMISSIONS> <PERFORM ,V?LISTEN ,LOBBY>)
       (<EQUAL? ,HERE ,DEAD-LETTERS> <PERFORM ,V?LISTEN ,GALLERY>)
       (<EQUAL? ,HERE ,QUIET-HALL>
        <COND (<NOT <MS-LISTEN-AGAIN>> <PERFORM ,V?LISTEN ,QUIET-ROOM>)>)
       (<NOT <EQUAL? ,HERE ,SIGNAL-BOOTH>> <MS-DISTRICT-LISTEN>)
       (T <PERFORM ,V?LISTEN ,READING-BASIN>)>
 <RTRUE>>

;"Museum districts."

;"Native Zork actions for the additional districts. All world declarations live in dungeon.zil."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>

<GLOBAL MS-DOME-DONE <>>

<GLOBAL MS-RETURN-DONE <>>

<GLOBAL MS-RETURN-LOOP <>>

<ROUTINE MS-DISTRICT-CODA ()
 <COND (,MS-BENCH-STAYED
        <TELL "You lay your free hand flat on the desk. The same small knock comes up through the wood." CR>)>
 <COND (<OR ,MS-RETURN-DONE ,MS-DOME-DONE>
        <TELL "Back in the booth, the spaces between sounds don't seem quite as empty." CR>
        <COND (,MS-RETURN-DONE <TELL "You know now how a reply can differ without erasing what came first." CR>)>
        <COND (,MS-DOME-DONE <TELL "The interval is measured without sending another person's silence through the city." CR>)>)>>

<ROUTINE MS-RACK-WEIGHT-F ()
 <COND (<VERB? EXAMINE TAKE PULL MOVE>
        <TELL "The weight is fixed to a rail. It once held the address books shut. The back reads: ADDRESS-FREE TEST CIRCUIT, CABLE CABINET TO THE SOUTH." CR>)>>

<ROUTINE MS-CABLE-CABINET-F ()
 <COND (<VERB? EXAMINE SEARCH OPEN LOOK-INSIDE>
        <TELL "The cabinet doors stand open.">
        <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <TELL " A practice lead lies in the recess.">)>
        <TELL " A diagram connects the return socket to the east with the verification bell to the south." CR>)>>

<ROUTINE MS-REGISTER-RACK-F ()
 <COND (<VERB? EXAMINE> <TELL "Address books were kept flat here so a curled edge could not expose a name." CR>)
       (<VERB? SEARCH> <TELL "A divider reads DEPOSIT IS NOT PERMISSION. Under it are trays for learning the equipment, without touching a real destination." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-REGISTER-RACK>> <TELL "You leave the register rack in its place. Address books were kept flat here so a curled edge could not expose a name." CR>)>>

<ROUTINE MS-LEAD-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <TELL "A practice lead lies in the open cable cabinet. Its protective sleeve has been repaired with a paper label.">)
              (T <TELL "The open cable cabinet is empty apart from the outline of two connectors.">)>
        <TELL " North leads to Register Landing. East leads to Circuit Bay. South leads to Tone Fold." CR>)>>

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

<ROUTINE MS-ISOLATION-STUD-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-DOME-DONE <TELL "One pale circle records a proven interval. The city heard no test." CR>) (T <TELL "It marks an interval without broadcasting it. The stud is dark." CR>)>)
       (<VERB? PUSH>
        <COND (,MS-DOME-DONE <TELL "One pale circle records a proven interval. The city heard no test." CR>)
              (T <SETG MS-DOME-DONE T> <SCORE-UPD 5> <TELL "One white circle expands and contracts without being heard. Nobody out in the city had to be woken to prove this circuit works." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ISOLATION-STUD>> <TELL "You leave the isolation stud in its place. It marks an interval without broadcasting it. The stud is dark." CR>)>>

<ROUTINE MS-TEST-SCORECARD-F ()
 <COND (<VERB? EXAMINE> <TELL "The embossed line near the bottom leaves room to record one quiet test, not its contents." CR>)
       (<VERB? LOOK-UNDER> <TELL "On the back someone wiped away the words PASS or FAIL but left the date. The night this happened mattered." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TEST-SCORECARD>> <TELL "You leave the test scorecard in its place. The embossed line near the bottom leaves room to record one quiet test, not its contents." CR>)>>

<ROUTINE MS-WORK-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "The wear at the front has the shape of a bench no longer in the room." CR>)
       (<VERB? RUB> <TELL "You feel one rough seam at the corner. The apron will hold a small object even when the wearer turns it inside out." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WORK-APRON>> <TELL "You leave the work apron in its place. The wear at the front has the shape of a bench no longer in the room." CR>)>>

<ROUTINE MS-PAINTED-BASELINE-F ()
 <COND (<VERB? EXAMINE> <TELL "The paint stops where it would have met a little peg for a flag." CR>)
       (<VERB? RUB> <TELL "A thumb rubbed all the way along it comes back clean. It was left to mark a place, not to call anybody to it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PAINTED-BASELINE>> <TELL "You leave the painted baseline in its place. The paint stops where it would have met a little peg for a flag." CR>)>>

<ROUTINE MS-DISTRICT-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,QUIET-HALL>
        <CHOICE "museum.annex.entry.3" "Explore Test Gallery" "north" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,DEAD-LETTERS>
        <CHOICE "museum.annex.entry.2" "Explore Accession Walk" "east" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,ADMISSIONS>
        <CHOICE "museum.annex.entry.1" "Explore Register Landing" "up" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-REGISTER-LANDING>
        <CHOICE "museum.annex.1.1.inspect" "Examine the register rack" "examine register rack" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.1.try" "Search the register rack" "search register rack" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.1.south" "Go south to Lead Locker" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.1.down" "Go down to Admissions" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LEAD-LOCKER>
        <COND (<OR <HELD? ,MS-PRACTICE-LEAD> <IN? ,MS-PRACTICE-LEAD ,HERE>> <CHOICE "museum.annex.1.6.inspect" "Examine the practice lead" "examine practice lead" ,CHOICE-INVESTIGATE 76> <CHOICE "museum.annex.1.6.try" "Rub the practice lead" "rub practice lead" ,CHOICE-INTERACT 73> <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <CHOICE "museum.annex.1.6.take" "Carry the practice lead" "take practice lead" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "museum.annex.1.6.north" "Go north to Register Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.east" "Go east to Circuit Bay" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.south" "Go south to Tone Fold" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY>
        <CHOICE "museum.annex.1.7.inspect" "Examine the return socket" "examine return socket" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.7.try" "Listen to the return socket" "listen to return socket" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,MS-PRACTICE-LEAD> <NOT ,MS-RETURN-LOOP>> <CHOICE "museum.annex.1.7.return-loop" "Put practice lead in return socket" "put practice lead in return socket" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.7.west" "Go west to Lead Locker" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.south" "Go south to Clerk's Balcony" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TONE-FOLD>
        <CHOICE "museum.annex.1.10.inspect" "Examine the verification bell" "examine verification bell" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.10.try" "Listen to the verification bell" "listen to verification bell" ,CHOICE-INTERACT 73>
        <COND (<AND ,MS-RETURN-LOOP <NOT ,MS-RETURN-DONE>> <CHOICE "museum.annex.1.10.return-done" "Knock on verification bell" "knock on verification bell" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.10.north" "Go north to Lead Locker" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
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
        <CHOICE "museum.annex.2.1.north" "Go north to Receiving Table" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.1.west" "Go west to Dead Letters" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TEST-GALLERY>
        <CHOICE "museum.annex.3.9.inspect" "Examine the isolation stud" "examine isolation stud" ,CHOICE-INVESTIGATE 76>
        <COND (<NOT ,MS-DOME-DONE> <CHOICE "museum.annex.3.9.dome-done" "Press isolation stud" "press isolation stud" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.9.south" "Go south to Quiet Hall" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.9.east" "Go east to Far Dais" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-FAR-DAIS>
        <CHOICE "museum.annex.3.11.inspect" "Examine the test scorecard" "examine test scorecard" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.11.try" "Look under the test scorecard" "look under test scorecard" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.11.west" "Go west to Test Gallery" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.3.11.up" "Go up to Sky Court" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-GREY-STAIRS>
        <CHOICE "museum.annex.4.11.inspect" "Examine the work apron" "examine work apron" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.11.try" "Rub the work apron" "rub work apron" ,CHOICE-INTERACT 73>
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.4.11.down" "Go down to Clerk's Balcony" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-SKY-COURT>
        <CHOICE "museum.annex.6.11.inspect" "Examine the painted baseline" "examine painted baseline" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.11.try" "Rub the painted baseline" "rub painted baseline" ,CHOICE-INTERACT 73>
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.6.11.down" "Go down to Far Dais" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

<ROUTINE MS-DISTRICT-LISTEN ()
 <COND
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY> <PERFORM ,V?LISTEN ,MS-RETURN-SOCKET>)
       (<EQUAL? ,HERE ,MS-TONE-FOLD> <PERFORM ,V?LISTEN ,MS-VERIFICATION-BELL>)
       (T <TELL "Nothing here is on the public feed. You can hear only the room you are in." CR>)>>

;"Reader actions."

<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,MS-RECEIVING-TABLE>
        <CHOICE "museum.mira" "Watch Mira at work" "examine Mira" ,CHOICE-INVESTIGATE 78>
        <COND (<HELD? ,MESSAGE-SPOOL>
               <CHOICE "museum.mira.fold" "Show Mira the folded tape" "show spool to Mira" ,CHOICE-INTERACT 89>)>)
       (<AND <EQUAL? ,HERE ,QUIET-HALL> ,MS-BENCH-PENDING>
        <CHOICE "museum.bench.listen" "Keep your hands still and listen" "listen to bench" ,CHOICE-INTERACT 97>)>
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

;"Loan return."

<ROUTINE MS-MIRA-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mira draws her thumbnail along the tape until it curls. She can explain the loan or the slip without putting the tape down." CR>
        <COND (<AND <HELD? ,MESSAGE-SPOOL> <NOT ,MS-MIRA-BENCH>>
               <TELL "The scraper stops for a moment when she sees the wooden spool in your hand. Then it goes on." CR>)>)
       (<AND <VERB? SHOW> <EQUAL? ,PRSI ,MS-MIRA>>
        <COND (<NOT <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
               <TELL "Mira keeps one finger on the tape she is lifting. “If it's not the last spool, leave it where it belongs. I'm trying to get one table empty before they come for it.”" CR>)
              (,MS-MIRA-BENCH
               <TELL "“I remember the fold,” Mira says. “I didn't say I remembered who made it.” She folds her own scrap of tape so none of the sticky side shows." CR>)
              (T <SETG MS-MIRA-BENCH T> <SCORE-UPD 5>
                 <TELL "Mira puts down her scraper and looks at the folded end without touching it. “My sister used to fold our tickets like that. Then she'd sit in the Quiet Hall with her hands flat on the bench, so I wouldn't think she was waiting for me to say something.” Mira puts her own hand flat on the table. “I kept getting up to fetch a glass of water.” She takes up her scraper again. “Don't ask me if this one was hers. I only know the fold.”" CR>)>)
       (<VERB? HELLO>
        <TELL "“Evening.” She pulls the last bit of tape up with both thumbs. “Sorry. It had forty years to get good at sticking.”" CR>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,MESSAGE-SPOOL>
               <COND (,MS-MIRA-BENCH <TELL "“I recognize the fold,” Mira says. “I couldn’t tell you who spoke into the recorder.”" CR>)
                     (T <TELL "“The catalogue says blank. If you want to know whether I recognize the spool, show it to me.”" CR>)>)
              (<AND ,MS-MIRA-BENCH <EQUAL? ,PRSI ,MS-SISTER-TOPIC>>
               <TELL "“She used to lay her hands flat on that bench. I could have just stayed there beside her.”" CR>)
              (<EQUAL? ,PRSI ,MS-LOAN-TOPIC>
               <TELL "Mira brushes the last grey crumbs into her palm. “The loan came back in time. The table is what's left of the evening.” She goes back to her scraping." CR>)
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

<ROUTINE MS-PUBLIC-NICHE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "An earcap left a pale oval on the display felt. The label reads RETURNED. The Receiving Table is to the east." CR>
        <RTRUE>)>>

<ROUTINE MS-EARCAP-MARK-F ()
 <COND (<VERB? EXAMINE SEARCH TAKE RUB> <TELL "The earcap is gone. Only its pale outline in the felt and the enamel label remain." CR>)>>

<ROUTINE MS-CUSTODY-LABEL-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "RETURNED. You can tell the loan came back without knowing whose hand brought it. The display is deliberately empty." CR>)
       (<VERB? PUSH MOVE SPIN>
        <TELL "The plate is captive on its spring. It won't be made to say RETURNED by someone on this side of the wall." CR>)
       (T <RFALSE>)>
 <RTRUE>>
