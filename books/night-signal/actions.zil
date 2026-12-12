<SYNTAX HINT = V-NIGHT-HINT>
<SYNTAX CLUEWHERE = V-NIGHT-HINT-WHERE>
<SYNTAX CLUEHOW = V-NIGHT-HINT-HOW>
<SYNTAX CLUESAY = V-NIGHT-HINT-SAY>
<SYNONYM HINT HINTS>
<SYNONYM FIT INSTALL>
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX USE OBJECT ON OBJECT = V-NIGHT-USE>
<SYNTAX SPEAK INTO OBJECT = V-NIGHT-SPEAK>
<SYNTAX BROADCAST = V-NIGHT-BROADCAST>
<SYNTAX TURN OBJECT (FIND TURNBIT) = V-NIGHT-TURN>

<SYNTAX SHOW OBJECT (HELD HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX TAKE OFF OBJECT = V-NIGHT-UNWEAR>

<GLOBAL GRILLE-OILED <>>
<GLOBAL AERIAL-OILED <>>
<GLOBAL IVO-SAW-LIGHT <>>
<GLOBAL TURNOUT-MARKED <>>
<GLOBAL HEADSET-WORN <>>
<GLOBAL CRANK-SEATED <>>
<GLOBAL VAULT-DRAINED <>>
<GLOBAL FUSE-SEATED <>>
<GLOBAL COIL-SEATED <>>
<GLOBAL ROPE-TIED <>>
<GLOBAL AERIAL-RAISED <>>
<GLOBAL CROSSING-OPEN <>>
<GLOBAL BROADCAST-SENT <>>
<GLOBAL HINT-STAGE 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,GATEHOUSE> <SETG VERBOSE T> <SETG LIT T>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
	<STORY-SOUND "thunder">
	<TELL "The bridge downstream has washed out, and a bus is heading straight for it. Get the station on air and warn the driver." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP> <AGAIN>>

<GLOBAL RIDGE-CHECKED <>>
<ROUTINE RIDGE-REPORT ()
    <STORY-SOUND "static"> <STORY-SPEECH "ivo" "Saw your light. I walked down to the bend. The road is gone past it, but the gravel turnout is dry."> <CRLF> <RTRUE>>

<ROUTINE I-RIDGE-REPORT ()
    <DISABLE <INT I-RIDGE-REPORT>>
    <SETG RIDGE-CHECKED T>
    <COND (<EQUAL? ,HERE ,LOOKOUT ,GATEHOUSE> <CRLF> <RIDGE-REPORT>) (T <RFALSE>)>>

<ROUTINE GATEHOUSE-F (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <COND (,FUSE-SEATED <TELL "A line of light shows under the relay door. ">)
                 (T <TELL "The station lights are out. ">)>
           <TELL <GETP ,HERE ,P?LDESC> CR> <RTRUE>)>>

<ROUTINE DRAIN-LANDING-F (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL <GETP ,HERE ,P?LDESC> " ">
           <COND (<FSET? ,GRILLE ,OPENBIT> <TELL "The grille stands open. A ladder leads down to the sluice." CR>)
                 (T <TELL "A grille covers a shaft down." CR>)> <RTRUE>)>>

<ROUTINE VALLEY-MAP-F ()
    <COND (<VERB? EXAMINE READ SEARCH>
           <COND (,TURNOUT-MARKED <TELL "A thick pencil loop catches the last patch of gravel before the bend. Mina has written the three stop tones beside it." CR>)
                 (T <TELL "The road bends out of sight of the ridge. A thumb has rubbed the paper almost through where the bus route should be." CR>)> <RTRUE>)
          (<VERB? TAKE MOVE> <TELL "Mina pins the corners down with both elbows." CR> <RTRUE>)>>

<ROUTINE RADIO-F ()
    <COND (<AND <VERB? LISTEN> ,RIDGE-CHECKED> <RIDGE-REPORT>)
          (<VERB? LISTEN>
	       <STORY-SOUND "static"> <TELL "Mina comes through in a whisper. ">
	       <STORY-SPEECH "whisper" "I'm in the studio. The bus is already on the valley road. I'll stay by the microphone."> <CRLF> <RTRUE>)
	      (<VERB? EXAMINE> <TELL "The hand radio runs on its own battery. Three knocks come through the speaker, then a pause." CR> <RTRUE>)>>

<ROUTINE RECEIVER-F ()
    <COND (<AND <VERB? LISTEN> ,RIDGE-CHECKED> <RIDGE-REPORT>)
          (<VERB? LISTEN>
	       <STORY-SOUND "static"> <TELL "Ivo answers from the road crew. ">
	       <COND (,IVO-SAW-LIGHT <STORY-SPEECH "ivo" "Saw your light. I know where to look for you after this.">)
	             (T <STORY-SPEECH "ivo" "We're on the ridge. We can see the bus, but it can't see us. The station signal reaches the driver.">)> <CRLF> <RTRUE>)
	      (<VERB? EXAMINE> <TELL "The receiver has a single speaker and no talk switch. It picks up the road crew." CR> <RTRUE>)>>

<ROUTINE PUMP-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL <GETP ,HERE ,P?LDESC> " ">
	       <COND (,VAULT-DRAINED <TELL "The vault steps lie clear." CR>)
	             (T <TELL "Water covers the cable vault steps." CR>)>
	       <RTRUE>)>>

<ROUTINE BOARD-F ()
	<COND (<VERB? PUSH MOVE>
	       <COND (,CROSSING-OPEN <TELL "The plank is already across the gap." CR>)
                 (<EQUAL? ,HERE ,LOOKOUT> <TELL "The plank is on the other side. You can't reach it from here." CR>)
	             (T <SETG CROSSING-OPEN T>
	                <STORY-SOUND "clank"> <TELL "The plank swings out and hits the far ledge. The crossing to the lookout is open." CR>)>
	       <RTRUE>)
	      (<AND <VERB? EXAMINE> ,CROSSING-OPEN> <TELL "Both ends rest on stone. Boot prints run across the wet grain." CR> <RTRUE>)
          (<AND <VERB? EXAMINE> <EQUAL? ,HERE ,LOOKOUT>> <TELL "The hinge is on the station side. From there the plank can swing across the gap." CR> <RTRUE>)
	      (<VERB? EXAMINE> <TELL "One end is bolted to a hinge. The other end can reach the far ledge." CR> <RTRUE>)>>

<ROUTINE METER-F ()
	<COND (<VERB? EXAMINE READ> <TELL "The battery still has power. The cable runs on to the service panel." CR> <RTRUE>)>>

<ROUTINE SEAT-PART (PART FIXTURE)
	<MOVE .PART .FIXTURE>
	<FCLEAR .PART ,TAKEBIT>
	<FSET .PART ,NDESCBIT>>

<ROUTINE V-NIGHT-USE ()
	<COND (<EQUAL? ,PRSI ,SOCKET ,PANEL ,RACK> <SEAT-NIGHT-PART>)
	      (<EQUAL? ,PRSO ,OILCAN> <OIL-FIXTURE ,PRSI>)
	      (<EQUAL? ,PRSI ,AERIAL> <ATTACH-ROPE>)
	      (<EQUAL? ,PRSI ,GRILLE> <RELEASE-GRILLE ,PRSO>)
	      (<EQUAL? ,PRSI ,SIGNAL-LAMP> <LOAD-SIGNAL-LAMP ,PRSO>)
	      (T <TELL "Those parts do not connect." CR> <RTRUE>)>>

<ROUTINE SEAT-NIGHT-PART ()
	<COND (<NOT <HELD? ,PRSO>> <TELL "You need to be holding it." CR>)
	      (<EQUAL? ,PRSI ,SOCKET>
	       <COND (,CRANK-SEATED <TELL "It is already seated." CR>)
	             (<NOT <EQUAL? ,PRSO ,CRANK>> <TELL "That won't fit the square hole." CR>)
	             (T <SEAT-PART ,CRANK ,SOCKET> <SETG CRANK-SEATED T>
	                <STORY-SOUND "clank"> <TELL "The square end fits. The crank clicks into place." CR>)>)
	      (<EQUAL? ,PRSI ,PANEL>
	       <COND (,FUSE-SEATED <TELL "It is already seated." CR>)
	             (<NOT <EQUAL? ,PRSO ,FUSE>> <TELL "The clip holds a ceramic fuse. That won't make contact." CR>)
	             (T <SEAT-PART ,FUSE ,PANEL> <SETG FUSE-SEATED T>
	                <STORY-SOUND "clank"> <TELL "The fuse snaps into the spring clip. The relay comes alive." CR>)>)
	      (<EQUAL? ,PRSI ,RACK>
	       <COND (,COIL-SEATED <TELL "It is already seated." CR>)
	             (<NOT <EQUAL? ,PRSO ,COIL>> <TELL "That doesn't match the two pins." CR>)
	             (T <SEAT-PART ,COIL ,RACK> <SETG COIL-SEATED T>
	                <STORY-SOUND "clank"> <TELL "The copper coil drops over the pins. The relay ticks once." CR>)>)>
	<RTRUE>>

<ROUTINE DRAIN-VAULT ()
	<COND (,VAULT-DRAINED <TELL "The sluice gate is up. Water runs past it and out through the culvert." CR>)
	      (<NOT ,CRANK-SEATED> <TELL "Your fingers slip on the square hole. The shaft needs something solid to turn it." CR>)
	      (T <SETG VAULT-DRAINED T>
	         <STORY-SOUND "water"> <TELL "The gate rises. Water rushes into the culvert. The cable vault is draining." CR>)>
	<RTRUE>>

<ROUTINE V-NIGHT-TURN ()
	<COND (<OR <EQUAL? ,PRSO ,SOCKET> <AND <EQUAL? ,PRSO ,CRANK> <IN? ,CRANK ,SOCKET>>>
	       <DRAIN-VAULT>)
	      (T <PRE-TURN>)>>

<ROUTINE CRANK-F ()
	<COND (<AND <VERB? TURN> <IN? ,CRANK ,SOCKET>> <DRAIN-VAULT>)>>

<ROUTINE SOCKET-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,SOCKET>> <SEAT-NIGHT-PART>)
	      (<VERB? TURN OPEN> <DRAIN-VAULT>)
	      (<VERB? EXAMINE>
	       <COND (,VAULT-DRAINED <TELL "The sluice gate is up. Water runs past it and out through the culvert." CR>)
	             (,CRANK-SEATED <TELL "The crank is seated in the square hole. The gate is still shut." CR>)
	             (T <TELL "The shaft has a square hole. The sluice gate is holding back the floodwater." CR>)>
	       <RTRUE>)>>

<ROUTINE PANEL-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,PANEL>> <SEAT-NIGHT-PART>)
	      (<VERB? EXAMINE>
	       <COND (,FUSE-SEATED <TELL "The fuse is seated. Current is reaching the relay." CR>)
	             (T <TELL "A ceramic fuse has cracked across the middle. One spring clip is empty." CR>)>
	       <RTRUE>)>>

<ROUTINE RACK-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,RACK>> <SEAT-NIGHT-PART>)
	      (<VERB? EXAMINE>
	       <COND (,COIL-SEATED <TELL "The coil sits on both pins. The cable to the antenna is connected." CR>)
	             (T <TELL "The socket has two brass pins. Its coil is missing." CR>)>
	       <RTRUE>)>>

<ROUTINE ATTACH-ROPE ()
	<COND (,ROPE-TIED <TELL "The rope runs from the antenna hook over the pulley." CR>)
	      (<NOT <EQUAL? ,PRSO ,TETHER>> <TELL "That won't hold the hook." CR>)
	      (<NOT <HELD? ,TETHER>> <TELL "You need to be holding it." CR>)
	      (T <MOVE ,TETHER ,MAST> <FCLEAR ,TETHER ,TAKEBIT> <SETG ROPE-TIED T>
	         <TELL "The loop catches the hook. You feed the free end over the pulley." CR>)>
	<RTRUE>>

<ROUTINE AERIAL-F ()
	<COND (<AND <VERB? TIE> <EQUAL? ,PRSI ,AERIAL>> <ATTACH-ROPE>)
	      (<VERB? MOVE> <TELL "The arm is too far over the edge to reach by hand." CR> <RTRUE>)
	      (<VERB? EXAMINE>
	       <COND (,AERIAL-RAISED <TELL "The antenna arm stands clear of the roof. The latch holds it in place." CR>)
	             (,ROPE-TIED <TELL "The rope runs from the antenna hook over the pulley." CR>)
	             (T <TELL "A loose antenna arm hangs below a pulley. There is a hook on the end." CR>)>
	       <RTRUE>)>>

<ROUTINE TETHER-F ()
	<COND (<AND <VERB? MOVE> ,ROPE-TIED>
	       <COND (,AERIAL-RAISED <TELL "The antenna arm stands clear of the roof. The latch holds it in place." CR>)
	             (T <SETG AERIAL-RAISED T>
	                <COND (,AERIAL-OILED <TELL "The oiled hinge turns without a scrape. The latch holds the antenna clear of the roof." CR>)
	                      (T <STORY-SOUND "clank"> <TELL "The antenna rises. A latch strikes home. The arm is clear of the roof." CR>)>)>
	       <RTRUE>)
	      (<VERB? EXAMINE> <TELL "One end has a sewn loop. The other is long enough to pull from a distance." CR> <RTRUE>)>>

<ROUTINE MINA-F ()
	<COND (<VERB? EXAMINE> <TELL "Mina taps the road on the map." CR> <RTRUE>)
	      (<VERB? TELL ASK LISTEN>
	       <COND (<AND ,FUSE-SEATED ,COIL-SEATED ,AERIAL-RAISED>
	              <TELL "Mina moves the pencil off the map. "> <STORY-SPEECH "mina" "The signal is good. One button sends the warning tone. Or you can tell them yourself.">)
	             (T <TELL "Mina taps the road on the map. "> <STORY-SPEECH "mina" "That's the bend before the bridge. They don't have to see the water if they hear us first.">)>
	       <CRLF> <RTRUE>)>>

<ROUTINE SIREN-F ()
	<COND (<VERB? PUSH> <SEND-WARNING T>)
	      (<VERB? EXAMINE> <TELL "The three dots mark the valley's flood warning. It plays over every receiver on the channel." CR> <RTRUE>)>>

<ROUTINE MIC-F ()
	<COND (<VERB? PUSH> <SEND-WARNING <>>)
	      (<VERB? EXAMINE> <TELL "The talk switch sends your voice to anyone tuned to the station." CR> <RTRUE>)>>

<ROUTINE V-NIGHT-SPEAK ()
	<COND (<EQUAL? ,PRSO ,MIC> <SEND-WARNING <>>)
	      (T <TELL "That isn't a microphone." CR> <RTRUE>)>>

<ROUTINE V-NIGHT-BROADCAST ()
	<COND (<EQUAL? ,HERE ,STUDIO> <SEND-WARNING <>>)
	      (T <TELL "The microphone is in the studio." CR> <RTRUE>)>>

<ROUTINE SEND-WARNING (USE-TONE)
	<COND (<NOT ,FUSE-SEATED> <TELL "The studio has no transmit power. The fuse clip in the control room is empty." CR>)
	      (<NOT ,COIL-SEATED> <TELL "The studio has power, but the relay can't carry the signal. Its coil is missing." CR>)
	      (<NOT ,AERIAL-RAISED> <TELL "The signal dies at the roof. The antenna still lies against the tiles." CR>)
	      (T
	       <COND (.USE-TONE <STORY-SOUND "warning"> <STORY-SOUND "warning"> <STORY-SOUND "warning">
	              <TELL "Three warning tones go down the valley. You see the bus lights hold at the bend." CR>)
	             (T <TELL "You press the switch. Bridge out. Stop at the bend. As you let go, the bus lights hold." CR>)>
	       <STORY-SOUND "static"> <TELL "A voice comes back over the air. ">
	       <STORY-SPEECH "ivo" "Bus stopped. Everyone's safe. Whoever got this station going, we heard you."> <CRLF>
	       <COND (,TURNOUT-MARKED <STORY-SPEECH "ivo" "The road crew is pulling up at the gravel turnout now."> <CRLF>)>
	       <TELL "Mina marks the bus on the map and passes you the pencil. The station is yours for the rest of the night." CR> <SETG BROADCAST-SENT T> <FINISH>)>
	<RTRUE>>

<ROUTINE NIGHT-HINT-STAGE ()
	<COND (<AND <NOT ,VAULT-DRAINED> <NOT ,CRANK-SEATED> <NOT <HELD? ,CRANK>>> 1)
	      (<AND <NOT ,VAULT-DRAINED> <NOT ,CRANK-SEATED>> 2)
	      (<NOT ,VAULT-DRAINED> 3)
	      (<AND <NOT ,COIL-SEATED> <NOT <HELD? ,COIL>>> 4)
	      (<NOT ,COIL-SEATED> 5)
	      (<AND <NOT ,FUSE-SEATED> <NOT <HELD? ,FUSE>>> 6)
	      (<NOT ,FUSE-SEATED> 7)
	      (<AND <NOT ,AERIAL-RAISED> <NOT ,ROPE-TIED> <NOT <HELD? ,TETHER>>> 8)
	      (<AND <NOT ,AERIAL-RAISED> <NOT ,ROPE-TIED>> 9)
	      (<NOT ,AERIAL-RAISED> 10)
	      (T 11)>>

<CONSTANT NIGHT-HINT-1
	<PTABLE "The sluice shaft needs a handle."
	        "The tool store is west of the gatehouse."
	        "Pick up the iron crank."
	        "Take the crank.">>

<CONSTANT NIGHT-HINT-2
	<PTABLE "The square end on the crank is a clue."
	        "The sluice is south of the pump room."
	        "Fit the crank into the square hole."
	        "Put the crank in the socket.">>

<CONSTANT NIGHT-HINT-3
	<PTABLE "The crank can move the gate."
	        "The crank is seated at the sluice."
	        "Rotate the seated crank to raise the gate."
	        "Turn the crank.">>

<CONSTANT NIGHT-HINT-4
	<PTABLE "The water was blocking access to a spare part."
	        "The cable vault is west of the pump room."
	        "Take the dry copper coil from the highest rack."
	        "Take the coil.">>

<CONSTANT NIGHT-HINT-5
	<PTABLE "The coil can close a gap in the signal path."
	        "The relay room is east of the control room."
	        "Seat the copper coil on the two brass pins."
	        "Fit the coil in the socket.">>

<CONSTANT NIGHT-HINT-6
	<PTABLE "The control panel has a broken fuse."
	        "The battery room is east of the workshop."
	        "Take the ceramic spare beside the meter."
	        "Take the fuse.">>

<CONSTANT NIGHT-HINT-7
	<PTABLE "Current stops at the broken fuse."
	        "The empty fuse clip is in the control room."
	        "Seat the spare in the service panel."
	        "Fit the fuse in the panel.">>

<CONSTANT NIGHT-HINT-8
	<PTABLE "The antenna hangs out of reach, but it has a hook."
	        "There is a rope in the workshop."
	        "Take the rope with the sewn loop."
	        "Take the rope.">>

<CONSTANT NIGHT-HINT-9
	<PTABLE "The rope loop can catch the antenna hook."
	        "The mast walk is east of the upper hall."
	        "Tie the rope to the antenna."
	        "Tie the rope to the antenna.">>

<CONSTANT NIGHT-HINT-10
	<PTABLE "The pulley changes the direction of the pull."
	        "Stand by the antenna on the mast walk."
	        "Pull the free end until the latch catches."
	        "Pull the rope.">>

<CONSTANT NIGHT-HINT-11
	<PTABLE "The station is ready to transmit."
	        "The studio is north of the control room."
	        "Use the siren button or speak into the microphone."
	        "Press the siren or press the microphone.">>

<CONSTANT NIGHT-HINTS
	<PTABLE NIGHT-HINT-1
	        NIGHT-HINT-2
	        NIGHT-HINT-3
	        NIGHT-HINT-4
	        NIGHT-HINT-5
	        NIGHT-HINT-6
	        NIGHT-HINT-7
	        NIGHT-HINT-8
	        NIGHT-HINT-9
	        NIGHT-HINT-10
	        NIGHT-HINT-11>>

<ROUTINE V-NIGHT-HINT () <NIGHT-HINT>>
<ROUTINE V-NIGHT-HINT-WHERE () <NIGHT-HINT 1>>
<ROUTINE V-NIGHT-HINT-HOW () <NIGHT-HINT 2>>
<ROUTINE V-NIGHT-HINT-SAY () <NIGHT-HINT 3>>

<ROUTINE NIGHT-HINT ("OPTIONAL" REQUESTED "AUX" STAGE LINES LEVEL)
	<SET STAGE <NIGHT-HINT-STAGE>>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>>
	       <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<SET LEVEL <COND (<AND .REQUESTED <NOT <ZERO? ,HINT-LEVEL>>> .REQUESTED) (T ,HINT-LEVEL)>>
	<SET LINES <GET ,NIGHT-HINTS <- .STAGE 1>>>
	<TELL <GET .LINES .LEVEL> CR>
	<COND (<ZERO? .LEVEL> <TELL "Ask where to look if you want another clue." CR>)>
	<COND (<AND <L? .LEVEL 3> <NOT <L? .LEVEL ,HINT-LEVEL>>> <SETG HINT-LEVEL <+ .LEVEL 1>>)
	      (<EQUAL? .LEVEL 3> <SETG HINT-LEVEL 3>)>
	<RTRUE>>

<ROUTINE LOOKOUT-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL <GETP ,HERE ,P?LDESC> " ">
	       <COND (,CROSSING-OPEN <TELL "A plank spans the gap." CR>)
	             (T <TELL "The gap in the catwalk is still open." CR>)>
	       <RTRUE>)>>

<ROUTINE MAST-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL <GETP ,HERE ,P?LDESC> " ">
	       <COND (,CROSSING-OPEN <TELL "A plank spans the gap." " ">)
                   (T <TELL "A plank is hinged at the lip of the gap. ">)>
	       <COND (,AERIAL-RAISED <TELL "The antenna stands clear of the roof." CR>)
	             (T <TELL "The antenna sags against the roof." CR>)>
	       <RTRUE>)>>

<ROUTINE V-SCORE ()
	<COND (,BROADCAST-SENT <RTRUE>)
	      (T <COND (<NOT ,FUSE-SEATED> <TELL "The station needs transmit power." CR>)>
	         <COND (<NOT ,COIL-SEATED> <TELL "The relay still needs its coil." CR>)>
	         <COND (<NOT ,AERIAL-RAISED> <TELL "The antenna still has to go up." CR>)>
	         <COND (<AND ,FUSE-SEATED ,COIL-SEATED ,AERIAL-RAISED>
	                <TELL "The station is on air. The warning can go out." CR>)>
	         <RTRUE>)>>


<ROUTINE RELEASE-GRILLE (TOOL)
	<COND (<FSET? ,GRILLE ,OPENBIT> <TELL "The grille is secured open. The ladder joins the drain landing to the sluice." CR>)
	      (<AND <NOT <EQUAL? .TOOL <> ,ROOMS>> <NOT <HELD? .TOOL>>> <TELL "You need to be holding it." CR>)
	      (<EQUAL? .TOOL ,SPANNER>
	       <COND (<EQUAL? ,HERE ,SLUICE> <TELL "The bolt heads are on the other side." CR>)
	             (<NOT ,GRILLE-OILED> <TELL "The bolts bind. Rust flakes off the threads." CR>)
	             (T <FSET ,GRILLE ,OPENBIT> <STORY-SOUND "clank">
	                <TELL "The spanner turns both bolts. The grille pivots clear of the ladder." CR>)>)
	      (<EQUAL? .TOOL ,WEDGE>
	       <COND (<NOT <EQUAL? ,HERE ,SLUICE>> <TELL "From here there is no gap beneath the latch." CR>)
	             (T <SEAT-PART ,WEDGE ,SLUICE> <FSET ,GRILLE ,OPENBIT>
	                <TELL "The wedge jams beneath the spring latch. The grille stays up when you let go." CR>)>)
	      (<EQUAL? .TOOL <> ,ROOMS> <TELL "The grille shifts a little, then catches. Its fasteners still hold." CR>)
	      (T <TELL "That cannot free the latch or grip the bolts." CR>)>
	<RTRUE>>

<ROUTINE GRILLE-F ()
	<COND (<VERB? KNOCK> <STORY-SOUND "clank"> <TELL "The knock rings down the shaft toward the sluice." CR> <RTRUE>)
	      (<VERB? OPEN> <RELEASE-GRILLE ,PRSI>)
          (<AND <VERB? CLOSE> <FSET? ,GRILLE ,OPENBIT>> <TELL "The grille is secured open. The ladder is the way out if the water rises." CR> <RTRUE>)
	      (<VERB? LISTEN> <TELL "You hear the sluice water through the shaft." CR> <RTRUE>)
	      (<VERB? SEARCH>
	       <COND (<FSET? ,GRILLE ,OPENBIT> <TELL "The grille is secured open. The ladder joins the drain landing to the sluice." CR>)
	             (<EQUAL? ,HERE ,SLUICE> <TELL "From below you can see a spring latch with a gap under it. The bolts are on the far face." CR>)
	             (,GRILLE-OILED <TELL "The bolt threads are wet with oil." CR>)
	             (T <TELL "The bolts bind. Rust flakes off the threads." CR>)>
	       <RTRUE>)
	      (<VERB? EXAMINE>
	       <COND (<FSET? ,GRILLE ,OPENBIT> <TELL "The grille is secured open. The ladder joins the drain landing to the sluice." CR>)
	             (<EQUAL? ,HERE ,SLUICE> <TELL "From below you can see a spring latch with a gap under it. The bolts are on the far face." CR>)
	             (T <TELL "Two rusted hex bolts hold the grille down. The ladder is just below it." CR>)>
	       <RTRUE>)>>

<ROUTINE SPANNER-F ()
	<COND (<VERB? EXAMINE> <TELL "The ring end fits an ordinary hex bolt. The open end is thin enough to slip behind a rail." CR> <RTRUE>)>>

<ROUTINE WEDGE-F ()
	<COND (<VERB? EXAMINE> <TELL "The thin edge is crushed from being pushed beneath a spring latch." CR> <RTRUE>)
	      (<AND <VERB? PUT-UNDER> <EQUAL? ,PRSI ,GRILLE>> <RELEASE-GRILLE ,WEDGE>)>>

<ROUTINE OIL-FIXTURE (TARGET)
	<COND (<NOT <HELD? ,OILCAN>> <TELL "You need to be holding it." CR>)
	      (<EQUAL? .TARGET ,GRILLE>
	       <COND (<EQUAL? ,HERE ,SLUICE> <TELL "Oil runs off the underside. The threads are on top." CR>)
	             (,GRILLE-OILED <TELL "The bolt threads are wet with oil." CR>)
	             (T <SETG GRILLE-OILED T> <TELL "Oil runs into the bolt threads. The rust loosens." CR>)>)
	      (<EQUAL? .TARGET ,AERIAL>
	       <COND (,AERIAL-OILED <TELL "The hinge already moves freely." CR>)
	             (T <SETG AERIAL-OILED T>
	                <COND (,AERIAL-RAISED <TELL "The hinge already moves freely." CR>)
	                      (T <TELL "A little oil frees the hinge. The antenna still needs to be raised." CR>)>)>)
	      (T <TELL "A drop of oil would do nothing there." CR>)>
	<RTRUE>>

<ROUTINE OILCAN-F ()
	<COND (<VERB? EXAMINE> <TELL "The narrow spout can reach the thread of a bolt or the seam of a hinge." CR> <RTRUE>)
	      (<AND <VERB? OIL> <EQUAL? ,PRSI ,OILCAN>> <OIL-FIXTURE ,PRSO>)>>

<ROUTINE LAMP-CELL-F ()
	<COND (<VERB? EXAMINE> <TELL "A brass stud sticks out from the top. The case is dry and intact." CR> <RTRUE>)
	      (<AND <VERB? TAKE> <IN? ,LAMP-CELL ,SIGNAL-LAMP>>
	       <FCLEAR ,SIGNAL-LAMP ,ONBIT> <RFALSE>)>>

<ROUTINE LOAD-SIGNAL-LAMP (CELL)
	<COND (<NOT <EQUAL? .CELL ,LAMP-CELL>> <TELL "The lamp has a narrow compartment for a dry cell." CR>)
	      (<NOT <HELD? .CELL>> <TELL "You need to be holding it." CR>)
	      (T <MOVE .CELL ,SIGNAL-LAMP> <TELL "The spring shuts behind the cell." CR>)>
	<RTRUE>>

<ROUTINE SIGNAL-LAMP-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,SIGNAL-LAMP>> <LOAD-SIGNAL-LAMP ,PRSO>)
	      (<AND <VERB? LAMP-ON> <NOT <IN? ,LAMP-CELL ,SIGNAL-LAMP>>>
	       <TELL "The switch clicks. The cell compartment is empty." CR> <RTRUE>)
	      (<VERB? LAMP-OFF> <V-LAMP-OFF> <RTRUE>)
	      (<VERB? EXAMINE>
	       <COND (<FSET? ,SIGNAL-LAMP ,ONBIT> <TELL "The hood keeps the beam narrow even in the rain." CR>)
	             (T <TELL "A hood narrows the lens to a slit. There is a spring in the cell compartment." CR>)>
	       <RTRUE>)
	      (<VERB? WAVE>
	       <COND (<NOT <FSET? ,SIGNAL-LAMP ,ONBIT>> <TELL "The lamp is off. Nobody can see the signal." CR>)
	             (<NOT <EQUAL? ,HERE ,LOOKOUT>> <TELL "The beam finds only the station wall from here." CR>)
	             (,IVO-SAW-LIGHT <TELL "Ivo answers with one flash from the ridge." CR>)
	             (T <SETG IVO-SAW-LIGHT T> <ENABLE <QUEUE I-RIDGE-REPORT 3>> <TELL "You sweep the beam across the ridge. A light blinks back. Ivo knows where you are." CR>)>
	       <RTRUE>)>>

<ROUTINE V-SHOW ()
	<TELL "They find no clue in it." CR> <RTRUE>>

<ROUTINE SIGNAL-CARD-F ()
	<COND (<VERB? EXAMINE> <TELL "Wax keeps the print dry. The bus route is drawn as a line along the bottom." CR> <RTRUE>)
	      (<VERB? READ> <TELL "Three tones mean stop before the bend. The gravel turnout is clear of the river." CR> <RTRUE>)
	      (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,MINA>>
	       <COND (,TURNOUT-MARKED <TELL "The gravel turnout is already circled on Mina’s map." CR>)
	             (T <SETG TURNOUT-MARKED T> <TELL "Mina circles the gravel turnout on the map and hands the card back." CR>
	                <STORY-SPEECH "mina" "I can send the road crew to that turnout when we go on air."> <CRLF>)>
	       <RTRUE>)>>

<ROUTINE V-NIGHT-UNWEAR ()
	<TELL "You are not wearing it." CR> <RTRUE>>

<ROUTINE HEADSET-F ()
	<COND (<VERB? EXAMINE> <TELL "A receiver is built into the left ear cup. Its dial is marked relay monitor." CR> <RTRUE>)
	      (<VERB? WEAR>
	       <COND (<NOT <HELD? ,HEADSET>> <TELL "You need to be holding it." CR>)
	             (,HEADSET-WORN <TELL "You are already wearing it." CR>)
	             (T <SETG HEADSET-WORN T> <TELL "You put on the headset. The rain goes quiet around you." CR>)>
	       <RTRUE>)
	      (<VERB? NIGHT-UNWEAR>
	       <COND (,HEADSET-WORN <SETG HEADSET-WORN <>> <TELL "You take off the headset. The storm sounds close again." CR>)
	             (T <TELL "You are not wearing it." CR>)>
	       <RTRUE>)
	      (<AND <VERB? DROP> ,HEADSET-WORN> <TELL "Take it off before you set it down." CR> <RTRUE>)
	      (<VERB? LISTEN>
	       <COND (<NOT ,HEADSET-WORN> <TELL "A faint test tone leaks from the left cup." CR>)
	             (<AND ,FUSE-SEATED ,COIL-SEATED ,AERIAL-RAISED> <TELL "A steady test tone. The signal path is complete." CR>)
	             (T <V-SCORE>)>
	       <RTRUE>)>>
