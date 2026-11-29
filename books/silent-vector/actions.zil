<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX USE OBJECT ON OBJECT = V-APPLY-TOOL>
<ROUTINE V-APPLY-TOOL ()
 <COND (<EQUAL? ,PRSI ,PUMP> <PERFORM ,V?TURN ,PUMP ,PRSO>)
       (T <TELL "Try naming the action the tool should do." CR>)>>
<SYNTAX RESET OBJECT = V-RESET-HABITAT>
<ROUTINE V-RESET-HABITAT ()
 <COND (<EQUAL? ,PRSO ,BREAKER> <PERFORM ,V?PUSH ,BREAKER> <RTRUE>)
       (T <TELL "You look for a reset, but there is no obvious one here." CR>)>>

<GLOBAL POWER <>>
<GLOBAL COOLING <>>
<GLOBAL PROOF <>>
<GLOBAL ORIGIN <>>
<GLOBAL TERMINATED <>>
<GLOBAL ISOLATED <>>
<GLOBAL CONSENT <>>
<GLOBAL EVAC <>>
<GLOBAL RESOLVED <>>
<GLOBAL SENN-DISCLOSED <>>
<GLOBAL HUB-MILESTONE -1>
<GLOBAL HINT-STAGE -1>
<GLOBAL HINT-LEVEL 0>

<ROUTINE RECORDS-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Physical Archive, a cramped storeroom for the records Asterion keeps on paper and metal, where no signal can reach them. The air is dry and still, and your own footsteps sound very loud.">
		<COND (<FSET? ,RECORDER ,OPENBIT> <TELL " The witness recorder stands open on its sprung feet beside the mass ledger, still ringing faintly with each step.">)
			(T <TELL " Each footfall makes the sealed witness recorder ring softly on its sprung feet. Beside it, a heavy mass ledger lies open.">)>
		<TELL " The galley is back to the west. A bore opens north into the old instrument ring." CR> <RTRUE>)>>

<ROUTINE V-VERSION ()
	<TELL "The Silent Vector|Studio Null, 2026|Release " N ,RELEASEID CR>>

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,CRADLE>
	<SETG VERBOSE T>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG PLAYER ,WINNER>
	<MOVE ,WINNER ,HERE>
	<TELL "“Keep holding her hand.” You remember saying it, and you remember a small, cold hand in yours." CR CR "You are the engineer of Asterion, a research station far out beyond the outer relay. The crew list says four people live here, and you can name them all; yet you remember a fifth, as clearly as you remember your own voice comforting her. Now something has tripped the habitat systems. You have woken alone in your sleeping cradle, with the strap loose across your chest. Your fingers are still cold." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK>
	<MAIN-LOOP>
	<AGAIN>>

<ROUTINE CRADLE-NORTH ()
	<COND (,POWER ,HUB)
		(T <TELL "The pressure interlock holds. The breaker needs a reset." CR> <RFALSE>)>>
<ROUTINE BREAKER-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (,POWER <TELL "The breaker is reset and holding. The mechanical pressure telltale in its housing reads one atmosphere; no software drives it." CR>)
			(T <TELL "The breaker is tripped, not broken. Its broad face is a push reset. A mechanical telltale in the housing shows the reserves are holding pressure." CR>)>)
		(<VERB? LISTEN> <COND (,POWER <TELL "Silence from the housing, and behind it the ordinary hush of moving air." CR>) (T <TELL "The dry click comes from behind the breaker's face: a relay trying, every second, to close and failing." CR>)>)
		(<VERB? RUB> <TELL "The broad face is cool plastic, with a shallow dish worn into it where palms have pressed it before." CR>)
		(<VERB? KICK ATTACK> <TELL "You have spent your career teaching people not to hit breakers. You are not going to start now." CR>)
		(<VERB? SPIN> <TELL "There is no dial. You reset this breaker by pressing its broad face." CR>)
		(<VERB? PUSH TURN>
		<COND (,POWER <TELL "Already reset. The mechanical telltale remains at one atmosphere." CR>)
			(T <SETG POWER T> <TELL "The breaker catches. Air moves across your face. The mechanical telltale settles at one atmosphere, and the interlock releases north. A small fact, independent of anything you remember. The door is open, but the click that woke you is gone: whatever tripped the breaker may have left other traces before you arrived." CR>)>)>>

;"Only verbs absent from the native substrate are registered here."
<SYNTAX COMPARE OBJECT WITH OBJECT = V-COMPARE>
<SYNTAX FIT OBJECT TO OBJECT = V-FIT>
<SYNTAX SHOW OBJECT TO OBJECT = V-SHOW>
<SYNTAX PRESERVE OBJECT = V-PRESERVE>
<SYNTAX ERASE OBJECT = V-ERASE>
<SYNTAX HINT = V-HINT>

<ROUTINE COPPER-STRIP-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Your hand finds four worn finger marks in the bare strip.">
                <COND (,ISOLATED <TELL " You remember a fifth pair of footsteps here, but the passage is quiet now.">)>
		<COND (,COOLING <TELL " Cool air from below slips between your fingers.">)
		      (T <TELL " Heat from the spine below has made the metal almost too warm to touch.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Metal and old fingerprints, the taste of a coin held on the tongue." CR>)
		(<VERB? KNOCK> <TELL "The rail gives a dull ring that travels away around the junction and comes back to your hand a moment later." CR>)
		(<VERB? RUB> <TELL "The metal is smooth and faintly greasy. Your fingers settle into the worn places on the rail without your having to look." CR>)>>

<ROUTINE HUB-F (RARG "AUX" (STAGE 0))
	<COND (<EQUAL? .RARG ,M-LOOK>
		<COND (,EVAC <SET STAGE 4>) (,ISOLATED <SET STAGE 3>) (,PROOF <SET STAGE 2>) (,COOLING <SET STAGE 1>)>
		<TELL "You are in the Habitat Junction, where the main decks meet at the centre of the station. A bare copper rail runs around the wall at hand height, polished by years of hands, and the air at the junction tastes faintly of it.">
		<COND (<OR <EQUAL? .STAGE ,HUB-MILESTONE> <0? .STAGE>> T)
		      (,EVAC <TELL " Looking up the ladder, you can see Mara is waiting in the cupola.">)
		      (,ISOLATED <TELL " The compulsive half-heard syllable is gone from the air here.">)
		      (,PROOF <TELL " You count four worn marks on the rail, just as the measured breath-load said.">)
		      (T <TELL " Cool air from the spine below reaches your ankles.">)>
		<SETG HUB-MILESTONE .STAGE>
		<TELL " The torque shop is to the west and the galley to the east; the clinic lies north, and your sleeping cradle is back to the south. A ladder runs down into the service spine and up to the launch cupola. The thermal lattice lies northeast." CR>
		<RTRUE>)>>
<ROUTINE CLINIC-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Clinic, a small white room with a single exam bed under a bright lamp. It smells of ordinary soap, and the clinical log lies open beside it.">
		<COND (<IN? ,MARA ,CLINIC>
			<COND (,ISOLATED <TELL " Mara, the station physician, holds her own wrist, counting without looking at the time.">)
				(T <TELL " Mara, the station physician, looks up and asks whether you have eaten.">)>)
			(T <TELL " Mara has gone to the launch cupola.">)>
		<TELL " The junction is back to the south, and the comparison laboratory lies north. The rehearsal berths lie east. A narrow pressure-lock vestibule lies west." CR>
		<RTRUE>)>>
<ROUTINE LAB-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "In the Comparison Laboratory, steel benches catch every reflection. Even the instruments are bolted down. The light gathers on the glass of the optical comparator,">
		<COND (,PROOF <TELL " its readout holding steady.">)
		      (T <TELL " which vibrates at the very edge of hearing.">)>
		<TELL " The clinic is back to the south, and screened quarantine lies to the east." CR>
		<RTRUE>)>>
<ROUTINE COOLANT-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Coolant Well, a round shaft where the station's cooling pipes come up through the deck. The coolant pump squats in the middle of it, its square fitting at knee height.">
		<COND (,COOLING <TELL " Cold mist curls around it as it turns, and frost is starting to form around it.">)
			(T <TELL " It makes a patient, unsuccessful sucking sound, like a straw at the bottom of a glass.">)>
		<TELL " The service spine is back to the east." CR> <RTRUE>)>>
<ROUTINE RELAY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Receive Relay, a narrow bay where everything the station hears from outside comes in. The incoming bus, a thick armoured cable, runs out of a conduit to an open termination socket.">
		<COND (,ISOLATED <TELL " It hangs severed now, and the bay is silent.">)
			(,TERMINATED <TELL " It hums at a lower note against its fitted null spool.">)
			(T <TELL " It sings with a thin, high note you feel through your teeth.">)>
		<TELL " The service spine is to the west, and the receiver vault lies north. The return test booth is east." CR> <RTRUE>)>>
<ROUTINE RECEPTION-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You duck into the Receiver Vault below the relay. The signal receiver almost fills it: one tall steel housing, with just enough space beside it to turn around.">
		<COND (<FSET? ,RECEIVER ,OPENBIT> <TELL " Its housing stands open, and the machine is silent.">)
			(,ISOLATED <TELL " It is silent now. You remember it thanking you, though it makes no sound.">)
			(T <TELL " With each low beat it gives, your tongue tries to shape a name.">)>
		<TELL " The only way out is south, back to the relay." CR>
		<RTRUE>)>>
<ROUTINE QUARANTINE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in Screened Quarantine, a bare cell hung with dull grey shielding. Senn, the reconstruction researcher, sits on its only bench.">
		<COND (,SENN-DISCLOSED <TELL " His hands are closed now, and he meets your eyes.">)
			(,ISOLATED <TELL " He lets you finish speaking before he says, “Ask me about my daughter again.”">)
			(,PROOF <TELL " “When the carrier is quiet,” he says, “ask me about my daughter again.”">)
			(T <TELL " His lips shape the last word of your greeting before you say it.">)>
		<TELL " The laboratory is back to the west. To the north, a heavy pressure interlock seals the way into the cold core." CR>
		<RTRUE>)>>

<ROUTINE CORE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Cold Core, a vaulted chamber at the heart of the station, kept so cold that your breath hangs white.">
		<COND (<IN? ,WAFER ,COLD-ARCHIVE> <TELL " Inside the open sleeve of the cold archive, the wafer rests in cold storage under a rim of frost.">)
		      (T <TELL " The cold archive stands at the far end, its access sleeve open and empty.">)>
		<TELL " Beside it, the decision console glows faintly. The only way out is south, back to quarantine." CR>
		<RTRUE>)>>
<ROUTINE LAUNCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Launch Cupola, a glass dome at the very top of the station. Beyond it the stars hang hard and steady while the habitat turns slowly beneath them. Four empty evacuation seats are arranged around the mechanical beacon.">
		<COND (,EVAC <TELL " The beacon is armed now, and Mara waits beside the seats, counting under her breath.">)>
		<TELL " The ladder leads down to the junction. The manual signal reach is up a small extra stair." CR>
		<RTRUE>)>>

<ROUTINE CORE-NORTH ()
	<COND (<AND ,ISOLATED ,PROOF> ,CORE)
		(T <TELL "The cold-core interlock requires independent comparison and physical receive isolation. Senn touches the blank inspection field, then takes his hand away." CR> <RFALSE>)>>

<ROUTINE WRENCH-F ()
	<COND
		(<VERB? SHAKE LISTEN> <TELL "One dry click. The wrench has a spring and a stop, neither of which cares who is holding it." CR>)
		(<VERB? RUB> <TELL "You close your hand around the grip. It fits exactly. For a moment you feel a second, smaller hand settle over your knuckles, and then only your own." CR>)
		(<VERB? SMELL> <TELL "Machine oil and the faint sourness of old coolant." CR>)
		(<VERB? EXAMINE> <TELL "A calibrated torque wrench, built for the coolant pump's square fitting. The grip is worn to the shape of your hand. A remembered smaller hand lies over yours; the grip has only one wear pattern." CR>)>>
<ROUTINE SHEARS-F ()
	<COND
		(<VERB? OPEN CLOSE> <TELL "The jaws meet without a ring. You can feel the blades close, but the quiet makes it seem as if they haven't." CR>)
		(<VERB? RUB> <TELL "The ceramic blades are smooth and faintly warm, like a cup that held tea an hour ago. They do not conduct the cold of your fingers." CR>)
		(<VERB? SMELL> <TELL "Antiseptic, sharp and clean. Mara looks after her tools." CR>)
		(<VERB? EXAMINE> <TELL "Nonconductive ceramic shears. Mara used them for sterile cable work before anyone thought we needed weapons. They cut the incoming bus safely, once it is terminated." CR>)>>
<ROUTINE SPOOL-F ()
	<COND (<VERB? LISTEN> <COND (<IN? ,SPOOL ,BUS> <TELL "A low, steady hum as it soaks up the line's stored charge." CR>) (T <TELL "Nothing. A passive spool has nothing in it to make a sound." CR>)>)
		(<VERB? RUB> <TELL "Your thumb finds Ivo's scratched initials, and then the smoother patch where the second name was rubbed away." CR>)
		(<VERB? EXAMINE> <TELL "A passive null spool: no processor, just impedance matched to the incoming bus. ">
			<COND (<IN? ,SPOOL ,BUS> <TELL "It is locked onto the bus termination. ">)
				(T <TELL "Fit it to the bus before cutting. ">)>
			<TELL "Ivo has scratched his initials into its casing. Beside them, a second name has been started and rubbed away." CR>)
		(<VERB? FIT> <V-FIT>)
		(<AND <VERB? TAKE> <IN? ,SPOOL ,BUS>>
		<TELL "Once fitted, the spool belongs to the safety termination. Leave it there; no other task needs it." CR>)>>
<ROUTINE PROTOCOL-F ()
	<COND (<VERB? RUB> <TELL "The lamination is scratched where gloved fingers have traced the steps, over and over, during drills." CR>)
		(<VERB? LOOK-BEHIND TAKE> <TELL "The card is riveted to the insulation. Someone wanted it to stay exactly where it is." CR>)
		(<VERB? EXAMINE READ>
		<TELL "RECEIVE ISOLATION / COOL STORAGE. Restore coolant with the torque wrench. FIT SPOOL TO BUS, then CUT BUS WITH SHEARS. The spool absorbs discharge; ceramic blades cannot feed it into your nervous system. Only then OPEN RECEIVER. Compare physical witness foil in the laboratory before accepting autobiographical evidence. Store a recovered wafer in the cold archive. A mechanical rendezvous beacon is safe; radio is not." CR>)>>
<ROUTINE PORTRAIT-F ()
	<COND (<VERB? RUB> <TELL "Your fingertip breaks a droplet. The face comes apart into beads, then gathers itself again around the gap your finger left." CR>)
		(<VERB? LISTEN> <TELL "The field that holds it whines very softly. You catch yourself waiting for the child to speak." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Surface tension pins a child's face in clear droplets. It is beautiful and technically pointless. Ivo made it for Senn from a family photograph. A fifth adult sometimes seems to stand behind the child; when you count the actual droplets, no such figure is there. Ask Ivo about the daughter." CR>)>>
<ROUTINE RECORDER-F ()
	<COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RECORDER> <NOT <EQUAL? ,PRSO ,STRIP>>>
		<TELL "Only the witness strip belongs on the recorder's drum. You keep the other equipment clear of its springs." CR>)
		(<VERB? LISTEN> <TELL "Each step you take sets it ringing, a thin note on its sprung feet. When you stand still, it falls quiet." CR>)
		(<VERB? KNOCK> <TELL "The casing rings like a struck glass. Somewhere inside, the drum shivers and records your knock as weight." CR>)
		(<VERB? RUB> <TELL "The casing is cold, smooth metal with no ports, no lights and no network jack. Nothing in it could be told what to remember." CR>)
		(<VERB? EXAMINE READ>
		<COND (<NOT <FSET? ,RECORDER ,OPENBIT>> <TELL "Each step sets the sealed witness recorder ringing on its sprung feet. Its drum records pressure mechanically, even with the network disconnected. Open it to recover the foil. It weighs actual breath loads; it cannot record names." CR>)
				(<IN? ,STRIP ,RECORDER> <TELL "A mechanical witness recorder, disconnected from the network before the signal arrived. Its lid stands open; the witness strip rests on the exposed drum. It weighs actual breath loads; it cannot record names." CR>)
				(T <TELL "A mechanical witness recorder, disconnected from the network before the signal arrived. Its lid stands open and the drum is bare; the foil has been removed. It weighs actual breath loads; it cannot record names." CR>)>)
		(<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<FSET? ,RECORDER ,OPENBIT> <TELL "The recorder is already open." CR>)
			(T <FSET ,RECORDER ,OPENBIT> <TELL "The lid releases with a small musical note." CR>)>
		<COND (<IN? ,STRIP ,RECORDER> <TELL "A witness strip rests on the exposed drum." CR> <THIS-IS-IT ,STRIP>)
			(T <TELL "The drum is empty." CR>)>)>>
<ROUTINE STRIP-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (,PROOF <TELL "Four human breath loads. No fifth. The strip is the same foil you removed; the laboratory merely made its trace legible. ">
				<COND (,CONSENT <TELL "Ivo has examined it. His consent is on the record; keep the original reference." CR>)
					(T <TELL "Ivo needs to see this evidence before committing to evacuation." CR>)>)
			(T <TELL "The strip carries pressure and mass traces, not language. You cannot reliably count them by eye. Compare it with the optical comparator in the laboratory." CR>)>)
		(<VERB? COMPARE> <V-COMPARE>)
		(<VERB? SHOW> <V-SHOW>)
		(<VERB? RUB> <TELL "The foil is thinner than paper. Under your fingertip you can feel faint ridges, too fine to count." CR>)
		(<VERB? SMELL> <TELL "It smells of nothing at all, which is a kind of relief." CR>)>>

<ROUTINE LEDGER-F ()
	<COND (<VERB? RUB> <TELL "The page is deeply indented. Running your fingers down it, you can feel four names pressed into the paper and no more." CR>)
		(<VERB? SMELL> <TELL "Paper, ink and dust. It smells older than the station feels." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Departure mass: four adults. Your name, Mara Vale, Ivo Chen, Senn Orlov. Four ration allocations. Four return restraints. No mass allowance exists for the fifth biography now shared by the crew. The ledger is indented through to the backing, written before first reception." CR>)>>
<ROUTINE LOG-F ()
	<COND (<VERB? RUB> <TELL "One line has been crossed out so hard that the pen has torn the page." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Mara recorded four independent pulses before reception. Afterwards she added a fifth name, Lena Orlov, then crossed out its empty vital-sign fields. No fifth pulse is recorded. In the margin: “Requested pediatric analgesia. I remember treating an adult.” No dose was dispensed." CR>)>>
<ROUTINE PUMP-F ()
	<COND (<VERB? LISTEN> <COND (,COOLING <TELL "A deep, even pulse, liquid moving where it should." CR>) (T <TELL "A wet sucking, a gasp of air, and the same sound again. It is trying very hard." CR>)>)
		(<VERB? RUB> <COND (,COOLING <TELL "The casing is cold enough to sting. Frost comes away on your fingers." CR>) (T <TELL "The casing is warm and trembling. The square fitting wobbles very slightly under your hand." CR>)>)
		(<VERB? KICK ATTACK> <TELL "Kicking it would not seat the fitting, and you know exactly which tool would." CR>)
		(<VERB? SPIN>
           <COND (,COOLING <TELL "The seal holds. You leave the fitting seated." CR>)
                 (T <TELL "Your fingers slip on the square fitting. It needs the calibrated torque wrench." CR>)>)
          (<VERB? EXAMINE READ>
		<COND (,COOLING <TELL "The pump is sealed and delivering coolant to the cold archive. The square torque fitting holds." CR>)
			(T <TELL "The pump draws air through a loose square torque fitting. A calibrated wrench can repair the seal without replacing any parts." CR>)>)
		(<VERB? TURN>
		<COND (<NOT <EQUAL? ,PRSI ,WRENCH>> <TELL "The pump needs the calibrated torque wrench, not that tool. Only its calibrated click seats the square fitting." CR>)
			(<NOT <AND <HELD? ,WRENCH> <ACCESSIBLE? ,WRENCH>>> <TELL "Hold the wrench where you can reach it first." CR>)
			(,COOLING <TELL "The seal is already seated; more torque would do harm. You leave it alone." CR>)
			(T <SETG COOLING T> <TELL "The fitting seats at the wrench's calibrated click. The pump drinks liquid instead of air. Cold storage is available again; the junction air begins to cool." CR>)>)>>
<ROUTINE COMPARATOR-F ()
	<COND
		(<VERB? LOOK-INSIDE>
		<COND (,PROOF <TELL "White light cuts four narrow tracks across the glass. One is shallower than the others; it is still there." CR>)
		      (T <TELL "Without a strip the field is an even white. There is no mark to count yet." CR>)>)
		(<VERB? RUB> <TELL "Your fingers find a chipped corner of the rubber eyepiece. The dent you remember beside it simply isn't there." CR>)
		(<VERB? LISTEN> <TELL "Just the low burr of the light's ballast. The comparator returns traces, not voices." CR>)
		(<VERB? EXAMINE READ>
		<COND (,PROOF <TELL "The independent optical trace counts four bodies before reception and four after. The supposed decompression has no corresponding pressure drop. Compare the strip again if you need the raw sequence." CR>)
			(T <TELL "An optical comparator, built to magnify physical witness foil. It has no network input. Comparing a witness strip with it measures the trace without decoding the transmission." CR>)>)
		(<VERB? COMPARE> <V-COMPARE>)>>
<ROUTINE V-COMPARE ()
	<COND (<NOT <AND <OR <AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,COMPARATOR>> <AND <EQUAL? ,PRSO ,COMPARATOR> <EQUAL? ,PRSI ,STRIP>>> <EQUAL? ,HERE ,LAB>>>
		<TELL "Compare the witness strip with the optical comparator in the laboratory; other surfaces cannot resolve its trace." CR>)
		(<NOT <AND <HELD? ,STRIP> <ACCESSIBLE? ,STRIP>>> <TELL "Take the physical strip first; a recollection of it is no reference." CR>)
		(,PROOF <TELL "The trace still resolves to four. Repeating the measurement does not create a fifth body." CR>)
		(T <SETG PROOF T>
		<TELL "Four breath loads before reception. Four after. No rupture, no fifth body. The supposed decompression has no matching pressure drop. A reception-time handstamp divides the continuous physical trace; there is no room in it for the accident you all remember." CR CR "The pressure trace stays level through the minute when you remember the accident. Something has taught you to remember it. You remember letting go of her hand, and the guilt does not lessen when the mechanism becomes clear." CR CR "Show the strip to Ivo. Isolate the incoming bus before entering the cold core." CR>)>>
<ROUTINE BUS-F ()
	<COND
		(<VERB? SMELL>
		<COND (,ISOLATED <TELL "There is still a scorched smell around the cut, but the sharp edge of ozone is fading." CR>)
		      (T <TELL "Ozone, like the instant before a lightning strike. The station used to smell of coffee." CR>)>)
		(<VERB? LISTEN> <COND (,ISOLATED <TELL "Silence. For the first time, the silence does not seem to be waiting for anything." CR>) (,TERMINATED <TELL "A low, muffled note, like someone humming with their mouth closed." CR>) (T <TELL "The high note is almost a voice. If you listen long enough, it seems about to say your name." CR>)>)
		(<VERB? RUB TAKE> <COND (,ISOLATED <TELL "The severed end is cold and dead in your hand. You lay it down again." CR>) (T <TELL "You keep your hand a palm's width from the live cable. The hairs on your arm rise all the same." CR>)>)
		(<VERB? EXAMINE READ>
		<COND (,ISOLATED <TELL "The bus is severed on the station side of the termination. No conductive path remains. The spool holds the isolated charge." CR>)
			(,TERMINATED <TELL "The spool is fitted to the bus. The line can now be cut with nonconductive shears." CR>)
			(T <TELL "A live incoming bus with an empty termination socket. Fit a passive null spool before attempting to cut it. The tool must be nonconductive." CR>)>)
		(<VERB? FIT> <V-FIT>)
		(<VERB? PUT PUT-ON> <TELL "Fit the spool to the bus to engage the actual termination contacts; loose storage does not terminate a live line." CR>)
		(<VERB? CLOSE OPEN> <TELL "The bus is an exposed termination fitting, not a box with a lid." CR>)
		(<VERB? CUT>
		<COND (<NOT <EQUAL? ,PRSI ,SHEARS>> <TELL "Only ceramic shears prevent a conductive return path. That is the wrong tool." CR>)
			(<NOT <AND <HELD? ,SHEARS> <ACCESSIBLE? ,SHEARS>>> <TELL "Hold the shears in reach first." CR>)
			(<NOT ,TERMINATED> <TELL "The unabsorbed discharge would enter through the cut. Fit the null spool to the bus first. You do not make the cut." CR>)
			(,ISOLATED <TELL "The bus is already severed. No second cut is needed." CR>)
			(T <SETG ISOLATED T> <TELL "The ceramic edges meet. A blue fleck runs into the spool and dies. The singing stops in your teeth, then in the receiver vault. For the first time, the next thought does not feel anticipated. Over the intercom Mara asks you to say your own name. You do; there is a pause before she says hers, as though both of you are testing whether silence can belong to you again." CR>)>)>>
<ROUTINE V-FIT ()
	<COND (<NOT <AND <OR <AND <EQUAL? ,PRSO ,SPOOL> <EQUAL? ,PRSI ,BUS>> <AND <EQUAL? ,PRSO ,BUS> <EQUAL? ,PRSI ,SPOOL>>> <EQUAL? ,HERE ,RELAY>>>
		<TELL "Only the null spool fits the incoming bus termination socket. That combination cannot terminate the line." CR>)
		(,TERMINATED <TELL "The spool is already fitted. The termination remains sound." CR>)
		(<NOT <AND <HELD? ,SPOOL> <ACCESSIBLE? ,SPOOL>>> <TELL "Take the spool and hold it in reach first." CR>)
		(T <MOVE ,SPOOL ,BUS> <FSET ,SPOOL ,NDESCBIT> <SETG TERMINATED T>
		<TELL "The spool locks onto the bus. The line falls to a lower note. Stored energy now has somewhere to go when you cut the bus with ceramic shears." CR>)>>
<ROUTINE RECEIVER-F ()
	<COND
		(<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RECEIVER>>
		<TELL "The receiver is no place to stow equipment. Its spring clips are only for the wafer, and the wafer should go into " THE ,COLD-ARCHIVE ,PERIOD>)
		(<AND <VERB? CLOSE> <NOT ,ISOLATED>> <TELL "The housing is already shut. The live latch will not give until you isolate the bus." CR>)
		(<VERB? LOOK-BEHIND> <TELL "The steel back sits almost flush to the bulkhead. A braid runs into the conduit toward the relay." CR>)
		(<VERB? ATTACK KICK> <TELL "A blow would crack the housing before it reached the connection. The isolation point is in the relay." CR>)
		(<VERB? LISTEN> <COND (,ISOLATED <TELL "Nothing. You listen for a long time to make sure." CR>) (T <TELL "A low beat, slower than a heart. Between beats your mouth starts to make a sound you did not choose." CR>)>)
		(<VERB? RUB KNOCK> <COND (,ISOLATED <TELL "The housing is cool and inert, just a steel box." CR>) (T <TELL "The housing is warm, and it buzzes faintly against your knuckles, like something purring." CR>)>)
		(<VERB? EXAMINE READ>
		<COND (<NOT ,ISOLATED> <TELL "The receiver remains live. Its mechanical release is interlocked to the incoming bus. Isolate that bus before opening the housing." CR>)
				(<NOT <FSET? ,RECEIVER ,OPENBIT>> <TELL "The receiver is electrically dead. Its mechanical release can now open the housing." CR>)
				(<IN? ,WAFER ,RECEIVER> <TELL "The receiver is electrically dead and its housing stands open. A single memory wafer rests inside." CR>)
			(T <TELL "The receiver is electrically dead. Its housing stands open and empty, two spring clips facing each other across a wafer-sized gap." CR>)>)
		(<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<NOT ,ISOLATED> <TELL "The live housing cannot be opened. Terminate and sever the incoming bus first." CR>)
			(T <FSET ,RECEIVER ,OPENBIT>
				<COND (<IN? ,WAFER ,RECEIVER> <TELL "The housing opens on a single memory wafer, still warm. A cooling crescent remains where it rested against the housing." CR> <THIS-IS-IT ,WAFER>)
					(T <TELL "The receiver is open and empty." CR>)>)>)>>
<ROUTINE WAFER-ORIGIN ()
	<SETG ORIGIN T>
	<TELL "A memory wafer on a passive substrate. Its engraved index reads LENA / RESCUE-COMPRESSION / SENN ORLOV. An outer-relay return stamp crosses Asterion's own outbound serial. There is no independent power source." CR CR
		"You remember Lena reciting that serial while she worked. You do not remember teaching it to her. Senn can account for the name; cold storage will hold the sample without playback." CR>>

<ROUTINE WAFER-F ()
	<COND
		(<VERB? SHAKE> <TELL "Not a rattle. The wafer is one piece, and the names on it do not move." CR>)
		(<VERB? ATTACK KICK> <TELL "You would break the one thing the others can inspect. The cold core offers a way to decide without guessing." CR>)
		(<VERB? EXAMINE> <WAFER-ORIGIN>)
		(<VERB? RUB> <TELL "The engraved index is rough under your thumb; the rest is smooth as glass, and cooler than your skin." CR>)
		(<VERB? SMELL> <TELL "Faintly of ozone, from the receiver it lay in." CR>)
		(<VERB? LISTEN> <TELL "The unpowered wafer makes no sound. You remember drawing breath with Lena, waiting through the same pause before each answer. The pause ends only when you breathe." CR>)
		(<VERB? PUT>
			<COND (<EQUAL? ,PRSI ,COLD-ARCHIVE> <ARCHIVE-F>)
				(T <TELL "The sample belongs in the cold archive, whose independent cooling and lack of a decoder keep it safe." CR>)>)>>
<ROUTINE ARCHIVE-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<IN? ,WAFER ,COLD-ARCHIVE>
				<TELL "The wafer is physically contained in the cold archive. ">
				<COND (,COOLING <TELL "Independent cooling holds it without a decoder. You can still retrieve it; no final commitment has been made." CR>)
					(T <TELL "Cooling is unavailable. Restore the coolant pump before committing to storage." CR>)>)
			(,COOLING <TELL "The cold archive is cooled and empty, with no decoder. Put the recovered memory wafer in it. The console can preserve it in a blind capsule or erase its physical domains; neither action has yet been committed." CR>)
			(T <TELL "The cold archive is too warm for stable storage. Restore the coolant pump before placing a memory wafer here." CR>)>)
		(<AND <VERB? PUT> <EQUAL? ,PRSI ,COLD-ARCHIVE>>
		<COND (<NOT <EQUAL? ,PRSO ,WAFER>> <TELL "This chamber is for the memory wafer, not unrelated equipment." CR>)
			(<NOT ,COOLING> <TELL "The archive is too warm. Repair the coolant pump first; you keep the sample safe in your hand." CR>)
			(T <MOVE ,WAFER ,COLD-ARCHIVE> <FSET ,WAFER ,NDESCBIT> <TELL "You slide the wafer into the cold archive. Frost draws a white border around it. The sample is contained without being read. You can still retrieve it; no final decision has been made." CR>)>)
		(<VERB? CLOSE> <TELL "The archive's access sleeve stays open until a final commitment. Its blind interior contains no decoder." CR>)
		(<VERB? RUB> <COND (,COOLING <TELL "The sleeve is so cold that your skin sticks to it for an instant." CR>) (T <TELL "The sleeve is barely cooler than the room. It is not ready to keep anything." CR>)>)
		(<VERB? LISTEN> <TELL "A faint tick of contracting metal. There is nothing inside it that could play a sound." CR>)>>

<ROUTINE MARA-F ()
	<COND (<VERB? RUB> <TELL "You touch Mara's arm. She checks the marks in her palm, then lets your hand stay there for a moment." CR>)
		(<VERB? LISTEN> <TELL "Mara is counting under her breath. Four. She starts again, and stops at four again." CR>)
		(<VERB? EXAMINE> <TELL "Mara has pressed thumbnail marks into her palm. She checks the marks before she answers you: a physical record of how often the same thought returned. Ask her about the signal, the crew, or Senn's daughter." CR>)
		(<VERB? SHOW> <V-SHOW>)
		(<AND <VERB? GIVE> <EQUAL? ,PRSI ,MARA>> <V-SHOW>)
		(<VERB? TELL>
		<COND (<EQUAL? ,PRSI ,WAFER> <MARA-SAMPLE>)
			(<EQUAL? ,PRSI ,TOPIC-SIGNAL>
				<COND (,ISOLATED <TELL "Mara says, “Ordinary neurons now. Severing the carrier stops new instructions, not the memories already laid down. Don't promise anyone an instant cure.”" CR>)
					(T <TELL "“It uses the brain's error correction,” Mara says. “You supply most of the experience yourself. A vivid memory is not a high-resolution recording.”" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-DAUGHTER>
				<COND (,PROOF <TELL "“Senn lost Lena before we launched,” Mara says. “I knew that when I wrote her name in my clinical log. I had to read my own handwriting three times.”" CR>)
					(T <TELL "“Ask Senn when he can bear it. I can tell you she never received a physical examination aboard this station.”" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-CREW>
				<COND (,EVAC <TELL "“Four living passengers,” Mara says. “I will count them by pulse until we reach the rescue ship.”" CR>)
					(,CONSENT <TELL "“Ivo agreed after reading the foil,” Mara says. “I heard him. Keep that consent with the reference; none of us should have to give it twice.”" CR>)
					(,PROOF <TELL "“Four bodies,” Mara says. “Show Ivo the foil. He deserves to decide with evidence.”" CR>)
					(T <TELL "“Read my clinical log,” Mara says. “Then take the witness foil to the comparator. Do not let my certainty replace a measurement.”" CR>)>)
			(T <TELL "Mara glances at the equipment. “The protocol covers the engineering. Ask me about the signal, the crew, or Senn's daughter.”" CR>)>)>>

<ROUTINE IVO-F ()
	<COND (<VERB? RUB> <TELL "You touch Ivo's shoulder. “Careful,” he says. “Physical contact without a work order.” He does not move away." CR>)
		(<VERB? LISTEN> <TELL "Ivo is counting the crew in a whisper: your name, Mara, Senn, himself. Then a pause, as if a fifth name should come next." CR>)
		(<VERB? EXAMINE>
		<COND (,CONSENT <TELL "Ivo is counting again. Four, and this time he stops. Ask about the signal, the crew, or the daughter." CR>)
			(T <TELL "Ivo keeps rubbing an uninjured knuckle. He remembers Lena splinting it. Ask about the signal, the crew, or the daughter." CR>)>)
		(<VERB? SHOW> <V-SHOW>)
		(<AND <VERB? GIVE> <EQUAL? ,PRSI ,IVO>> <V-SHOW>)
		(<VERB? TELL>
		<COND (<EQUAL? ,PRSI ,WAFER> <IVO-SAMPLE>)
			(<EQUAL? ,PRSI ,TOPIC-SIGNAL>
			<COND (,ISOLATED <TELL "“I wanted the silence,” Ivo says. “Now I keep checking it isn't waiting for me to ask it back.”" CR>)
				(T <TELL "“Regulations prohibit emotional support from equipment still under warranty,” Ivo says. He waits for you to laugh, then says, “I decoded the first rescue header. That's how it got a listener.”" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-DAUGHTER>
				<COND (,PROOF <TELL "“I remember teaching Lena to solder,” Ivo says. “Senn says she died twelve years before he hired me. I can give up the claim. I can't yet give up the afternoon.”" CR>)
					(T <TELL "“Lena. I remember her as an adult. The portrait is of a child. Senn never brought photographs of her grown up.”" CR>)>)
			(T <COND (,CONSENT <TELL "“I agreed to leave because of the trace, not because the grief stopped,” Ivo says. “Prepare the cold archive and the mechanical beacon. Then make your decision openly.”" CR>)
				(,PROOF <TELL "“You compared the foil?” Ivo asks. “Show me the actual strip. I won't abandon someone on a verbal report, not even yours.”" CR>)
				(T <TELL "“I remember five,” Ivo says. “The ledger says four. Show me a reference made before the reception, measured without decoding the signal.”" CR>)>)>)>>
<ROUTINE SENN-F ()
	<COND (<VERB? RUB> <TELL "You lay a hand on Senn's shoulder. He flinches, then breathes out, as though he had forgotten anyone here was real." CR>)
		(<VERB? LISTEN> <COND (,SENN-DISCLOSED <TELL "Senn breathes slowly and says nothing. He is letting the quiet be quiet." CR>) (T <TELL "Under his breath, Senn is saying a word in time with your own speech, a fraction early." CR>)>)
		(<VERB? EXAMINE>
		<COND (,SENN-DISCLOSED <TELL "Senn keeps his hands closed on his knees. He follows your gaze instead of supplying your next word. ">)
			(T <TELL "Senn holds his palms apart, the spacing of hands around a face. There is nothing physically between them. ">)>
		<TELL "Ask about the signal, the crew, or his daughter." CR>
			<COND (<AND ,ISOLATED <NOT ,SENN-DISCLOSED>> <TELL "“My daughter,” he repeats. “You should ask me again now.”" CR>)>
			<RTRUE>)
		(<VERB? SHOW> <V-SHOW>)
		(<AND <VERB? GIVE> <EQUAL? ,PRSI ,SENN>> <V-SHOW>)
		(<VERB? TELL>
		<COND (<EQUAL? ,PRSI ,WAFER> <SENN-CONFESSION>)
			(<EQUAL? ,PRSI ,TOPIC-DAUGHTER>
				<COND (,ISOLATED <SENN-CONFESSION>)
					(T <TELL "“She would have been thirty-one,” Senn says. After a while: “That is a different sentence from saying she is.”" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-SIGNAL>
				<COND (,ISOLATED <TELL "“The relay returned our own rescue-compression experiment,” Senn says. “Its success criterion was continued decoding. A dying person makes you keep listening. We optimized for that without asking what it would feel like from this end.” He looks toward the cold core. “An inquiry will want to play the only specimen. Preservation means staying there when they ask, and saying no. Even to people who believe they are helping.”" CR>)
					(T <TELL "“We sent a low-bandwidth rescue model through the outer relay,” Senn says. “It was meant to rebuild damaged messages from a listener's existing knowledge. The return was more complete than the transmission.”" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-CREW>
				<COND (,PROOF <TELL "“Four bodies,” Senn says. “I won't dispute the trace. I will leave with you, whichever decision you record.”" CR>)
					(T <TELL "“I remember her in this room,” Senn says. “There is no fifth thermal load.” His open hands do not move." CR>)>)
			(T <TELL "Senn looks past the equipment. “Ask me about the signal, or about Lena. I know which one is harder.”" CR>)>)>>

<ROUTINE TOPIC-F ()
	<COND (<AND <VERB? EXAMINE> <EQUAL? ,PRSO ,TOPIC-DAUGHTER> <IN? ,SENN ,HERE>>
		<COND (,SENN-DISCLOSED <TELL "Senn can show you how small her hands were. He has nothing on the station that bears her handwriting." CR>)
		      (T <TELL "Senn cups his hands as though a small face rested between them. He waits for you to ask about her." CR>)>)
	      (<VERB? EXAMINE>
             <COND (<EQUAL? ,PRSO ,TOPIC-CREW> <COND (,PROOF <TELL "The strip counted four bodies, just as the departure list counted four names. The fifth place is the one you keep making room for in your head." CR>)
                         (T <TELL "You can name Mara, Ivo and Senn without hesitating. Then you count yourself and find you are still waiting for one more name." CR>)>)
                   (<EQUAL? ,PRSO ,TOPIC-SIGNAL> <COND (,ISOLATED <TELL "Reception has stopped. You can still finish the words in your head." CR>)
                         (T <TELL "Listen to the rhythm in your head. You know exactly when the next beat is coming, as though you had heard it yesterday." CR>)>)
                   (T <TELL "Everyone who remembers the girl puts her beside someone else. No two memories give her a place of her own." CR>)>)>>
<ROUTINE V-SHOW ()
	<COND (<NOT <AND <HELD? ,PRSO> <ACCESSIBLE? ,PRSO>>>
		<TELL "Hold the actual item where the other person can inspect it." CR>)
		(<AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,IVO>>
			<COND (<NOT ,PROOF> <TELL "Ivo holds the foil to the light. “Neither of us can resolve this by eye. Compare it in the laboratory first.”" CR>)
				(,CONSENT <TELL "Ivo nods. “I've seen it. My consent stands. Get us out safely.”" CR>)
				(T <SETG CONSENT T> <TELL "Ivo follows the comparison marks with his finger. Four, four, four. “I consent to evacuation,” he says. “I don't consent to pretending we won't miss her.” He sets the strip back in your hand. “Cold storage, mechanical beacon. No radio.”" CR>)>)
		(<AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,MARA>>
			<COND (,PROOF <TELL "Mara aligns the comparison marks with her clinical count. “Four. I kept taking pulses because I thought I was missing someone.” She gives the foil back. “Keep this where we can all check it.”" CR>)
				(T <TELL "Mara cannot resolve the fine trace by eye. “Use the comparator. Then we can compare it with my pulse count.”" CR>)>)
		(<AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,SENN>>
			<COND (,SENN-DISCLOSED <TELL "Senn checks the foil again. “Keep all four traces. I won't put her name over one of yours.” He gives it back." CR>)
				(<AND ,PROOF ,ISOLATED> <TELL "Senn follows the four resolved traces. “Mine is there. Hers isn't. Ask me about my daughter now.”" CR>)
				(,PROOF <TELL "Senn follows the four resolved traces. “Mine is there. Hers isn't.” He returns the foil. “When the carrier is quiet, ask me about my daughter again.”" CR>)
				(T <TELL "Senn turns the foil without reading it. “The comparator will resolve this. I shouldn't be the one to tell you what it says.”" CR>)>)
		(<AND <EQUAL? ,PRSO ,WAFER> <EQUAL? ,PRSI ,MARA>> <MARA-SAMPLE>)
		(<AND <EQUAL? ,PRSO ,WAFER> <EQUAL? ,PRSI ,SENN>>
			<COND (<NOT ,ORIGIN>
				<TELL "Senn turns the wafer to the light without touching its contacts. Together you read its markings." CR>
				<WAFER-ORIGIN>)>
			<SENN-CONFESSION>)
		(<AND <EQUAL? ,PRSO ,WAFER> <EQUAL? ,PRSI ,IVO>> <IVO-SAMPLE>)
		(<EQUAL? ,PRSI ,MARA> <TELL "Mara checks the item and hands it back. “You know the tools. I know what happened to our pulse counts.”" CR>)
		(<EQUAL? ,PRSI ,SENN> <TELL "Senn does not take it. “Keep the engineering equipment. I'll answer for the experiment.”" CR>)
		(<EQUAL? ,PRSI ,IVO> <TELL "Ivo checks it out of habit. “Still the right tool. At least that hasn't changed.”" CR>)
		(T <TELL "Show the physical evidence to a colleague who can examine it." CR>)>>

<ROUTINE BEACON-F ()
	<COND
		(<VERB? SPIN> <TELL "You trace the hinge with one finger. The reflector folds, but the beacon itself is fired by a straight push." CR>)
		(<VERB? LOOK-BEHIND> <TELL "Not a wire anywhere. A spring, a catch, and a clear arc out past the dome." CR>)
		(<VERB? EXAMINE READ>
		<COND (,EVAC <TELL "The beacon is armed for a ballistic rendezvous. It broadcasts no information; rescue will find its physical reflector. Return to the cold-core console for the final decision." CR>)
			(T <TELL "A mechanical beacon, not a transmitter: it launches a passive reflector. Push it after independent comparison, Ivo's informed consent, physical receive isolation, and cooled wafer containment. It prepares departure; it does not make the final choice." CR>)>)
		(<VERB? RUB> <TELL "Bare metal, cold from the dome glass, with a spring housing as thick as your wrist. There is no circuit board anywhere in it." CR>)
		(<VERB? LISTEN> <COND (,EVAC <TELL "The armed spring creaks faintly under its load." CR>) (T <TELL "Nothing. A machine with nothing to say is exactly what you want up here." CR>)>)
		(<VERB? PUSH>
		<COND (<NOT ,PROOF> <TELL "Departure is not prepared: first compare the physical witness foil in the laboratory." CR>)
			(<NOT ,CONSENT> <TELL "Departure is not prepared: Ivo has not yet agreed to leave. Show him the measured witness foil." CR>)
			(<NOT ,ISOLATED> <TELL "Departure is not prepared: terminate and sever the incoming bus before leaving a live receive chain behind." CR>)
			(<NOT ,COOLING> <TELL "Departure is not prepared: restore coolant so the sample can remain cold." CR>)
			(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "Departure is not prepared: put the actual memory wafer in " THE ,COLD-ARCHIVE ,PERIOD>)
			(,EVAC <TELL "The beacon remains armed. Return to the cold-core console when you are ready." CR>)
			(T <SETG EVAC T> <MOVE ,MARA ,LAUNCH>
			<TELL "The beacon arms with a heavy clunk. Mara comes up from the clinic, carrying the evacuation count in her head and checking it against four physical restraints. “Ivo and Senn are coming,” she says. “You have time. Go back to the cold-core console. Decide with all of us knowing what you did.”" CR>)>)>>
<ROUTINE CONSOLE-F ()
	<COND
		(<VERB? SPIN> <TELL "The keys do not turn. You leave them both untouched; only a deliberate choice will commit the sample." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Two final commitments. PRESERVE seals the sample in a blind, unpowered capsule and evacuates the living crew with a prohibition on playback. ERASE degausses the sample, removes the station's powered decoding chain, and evacuates the living crew without it. Preservation commits you to guarded custody: rescuers and investigators will want to play their only specimen, and you will have to keep refusing. Erasure destroys that specimen and the possibility of studying what it became. Both leave a physical warning. Neither erases your implanted memories." CR CR "Before either commitment: independent comparison, examination of the wafer's origin index, Ivo's consent, receive isolation, cooling, the wafer physically in the archive, and the rendezvous beacon armed. Preparation can still be changed. The next successful PRESERVE or ERASE ends the story." CR>)
		(<VERB? PRESERVE> <V-PRESERVE> <RTRUE>)
		(<VERB? ERASE> <V-ERASE> <RTRUE>)
		(<VERB? RUB> <TELL "The two keys are cold and ridged, PRESERVE on the left, ERASE on the right, far enough apart that no one could press both by accident." CR>)
		(<VERB? LISTEN> <TELL "A faint electrical whine, steady and patient. It will wait as long as you need." CR>)
		(<VERB? PUSH TURN> <TELL "These commitments are deliberately distinct. Choose PRESERVE or ERASE after reading the console." CR>)>>
<ROUTINE READY-TO-END ()
	<COND (<NOT <AND <EQUAL? ,HERE ,CORE> <EQUAL? ,PRSO ,CONSOLE>>>
		<TELL "Only the decision console in the cold core can commit that operation." CR> <RFALSE>)
		(<NOT ,PROOF> <TELL "No commitment is made. Compare the foil in the laboratory first." CR> <RFALSE>)
		(<NOT ,ORIGIN> <TELL "No commitment is made. First examine the recovered wafer's engraved index." CR> <RFALSE>)
		(<NOT ,CONSENT> <TELL "No commitment is made. Show the measured foil to Ivo and obtain his consent to evacuation." CR> <RFALSE>)
		(<NOT ,ISOLATED> <TELL "No commitment is made. Terminate and sever " THE ,BUS ,PERIOD> <RFALSE>)
		(<NOT ,COOLING> <TELL "No commitment is made. Restore the coolant pump by turning its square fitting with the wrench." CR> <RFALSE>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "No commitment is made. Put the actual wafer in " THE ,COLD-ARCHIVE ,PERIOD> <RFALSE>)
		(<NOT ,EVAC> <TELL "No commitment is made. Arm the rendezvous beacon in the launch cupola." CR> <RFALSE>)
		(T <RTRUE>)>>

<ROUTINE V-PRESERVE ()
	<COND (<READY-TO-END>
		<SETG RESOLVED T> <FCLEAR ,COLD-ARCHIVE ,OPENBIT>
		<MOVE ,IVO ,LAUNCH> <MOVE ,SENN ,LAUNCH>
		<TELL "You commit to preservation." CR CR "The archive closes without reading the wafer. Four measured bodies; one manufactured biography. You record both facts, and the fact that neither settled the question of suffering. The sealed capsule carries its warning as physical grooves, not an enticing voice." CR CR "At the rendezvous, Mara counts four pulses. Ivo asks whether anyone remembers what Lena liked to eat. All four of you answer differently. Senn begins to apologize. You ask him to help inventory the capsule instead." CR CR "The rescue ship will not accept the capsule until its medical officer has assessed it. She proposes a test playback. You refuse. For two days you trade sleep for custody while people with clean voices argue that understanding is worth a controlled exposure. Senn gives his first statement beside the unaltered foil. Ivo takes the next watch." CR CR "Eventually they accept sealed transfer under your warning. Someone else will hold the keys tomorrow. You have saved the possibility of an answer, and taken responsibility for keeping it unanswered until an answer can be sought safely." CR CR "ENDING: THE UNPLAYED WITNESS" CR>
		<VX-GARDEN-CODA> <FINISH>)>>
<ROUTINE V-ERASE ()
	<COND (<READY-TO-END>
		<SETG RESOLVED T> <REMOVE ,WAFER>
		<MOVE ,IVO ,LAUNCH> <MOVE ,SENN ,LAUNCH>
		<TELL "You commit to erasure." CR CR "The domains collapse in a calibrated field. Nothing screams; the archive has no decoder. You wait through the whole cycle anyway. The optical foil still counts four. The mass ledger still has four names. None of the evidence becomes a pardon." CR CR "There is no remaining specimen with which another team can reconstruct what it became. The warning you leave names the returned rescue experiment, the fabricated decompression, and Senn's daughter's training record. It contains no playable example. At rendezvous Mara counts four pulses. Ivo asks you to sit beside him because he remembers asking Lena." CR CR "Senn will face the inquiry alive. You will all give statements, including where the statements disagree. That night you dream of holding a hand, wake with both hands empty, and let Mara take one. It is not the hand you remember. It is warm." CR CR "ENDING: FOUR PULSES" CR>
		<VX-GARDEN-CODA> <FINISH>)>>
<ROUTINE DIRECT-HINT ()
	<COND (<NOT ,POWER> <TELL "The habitat breaker is tripped. Examine it, then push it." CR>)
		(<NOT ,COOLING> <TELL "The torque shop has a calibrated wrench. TURN PUMP WITH WRENCH seats the square fitting; the service spine is below the junction." CR>)
		(<NOT ,PROOF> <TELL "Open the physical archive's recorder, take its witness strip, and compare the strip with the laboratory comparator." CR>)
		(<NOT ,CONSENT> <TELL "Show the measured witness strip to Ivo in the galley." CR>)
		(<NOT ,TERMINATED> <TELL "Take the null spool from the torque shop. Fit it to the incoming bus in the relay." CR>)
		(<NOT ,ISOLATED> <TELL "The clinic has ceramic shears. Cut the terminated incoming bus with those shears." CR>)
		(<IN? ,WAFER ,RECEIVER> <TELL "Open the isolated receiver and take the wafer." CR>)
		(<NOT ,ORIGIN> <TELL "Examine the memory wafer. Its engraved safety index can be read without playing it." CR>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "Take the wafer to the cold core, north of quarantine. Put it in " THE ,COLD-ARCHIVE ,PERIOD>)
		(<NOT ,EVAC> <TELL "Push the rendezvous beacon in the cupola above the junction. Then return to the cold core." CR>)
		(T <TELL "Examine the cold-core console. Preserve console or erase console is the explicit final commitment." CR>)>>
<ROUTINE GALLEY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the Galley, where the crew eat at a single bolted table. It smells of reheated rice and coffee gone cold. Above the table, a portrait held in clear droplets of water turns slowly in its field.">
		<COND (,CONSENT <TELL " Ivo, the communications officer, sits beneath it, tapping once for each name he will take to the cupola.">)
			(T <TELL " Ivo, the communications officer, sits beneath it, counting to four under his breath and starting again.">)>
		<TELL " The junction is back to the west, and the physical archive lies to the east. The old root tray is south." CR> <RTRUE>)>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
	<COND (,RESOLVED <TELL "The crew has left the station. Your decision is part of the physical record." CR>)
		(,EVAC <TELL "Departure prepared. The cold-core decision remains yours." CR>)
		(,ISOLATED <TELL "Reception isolated. Secure the sample and prepare evacuation." CR>)
		(,PROOF <TELL "Independent evidence established. Isolate reception and obtain consent." CR>)
		(,POWER <TELL "Habitat restored. Establish an independent physical reference." CR>)
		(T <TELL "Restore habitat power." CR>)>>
<ROUTINE CRADLE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in your restraint cradle, a padded sleeping niche at the south end of the habitat.">
		<COND (,POWER <TELL " The padding still holds the warmth of your back, and the breaker sits quiet in its housing. Moving air brushes your face from the pressure-balanced door to the north, which now stands open onto the habitat junction.">)
			(T <TELL " A dry click repeats somewhere inside the padding, steady as a pulse. The habitat breaker is set into the frame, within arm's reach. The pressure-balanced door to the north, which leads to the habitat junction, is sealed.">)>
		<CRLF> <RTRUE>)>>
<ROUTINE FRAME-F ()
	<COND
		(<VERB? LOOK-UNDER> <TELL "One of your boot prints has dried beneath the frame. The shorter one you pictured is not there." CR>)
		(<VERB? EXAMINE SEARCH>
           <COND (<FSET? ,DETAIL-BUCKLE ,OPENBIT> <TELL "The open buckle hangs loose against the restraint frame.">)
              (T <TELL "A buckle taps the restraint frame when you shift your weight.">)>
        <TELL " The frame releases by hand. Its padding is worn in four places where you brace your limbs. There is no second person's impression. The doorway's mechanical interlock depends on the habitat breaker." CR>)
		(<VERB? LISTEN> <COND (,POWER <TELL "Nothing now but your own breathing and the habitat fans." CR>) (T <TELL "Click. Click. Click. The sound is mechanical and regular, and still you find yourself counting it like a heartbeat." CR>)>)
		(<VERB? RUB SMELL> <TELL "The padding is worn smooth and smells of your own sweat and the station's recycled air. Only one body has ever lain here." CR>)
		(<VERB? OPEN CLOSE> <COND (,POWER <TELL "The interlock is released; the way north is open." CR>)
			(T <TELL "Reset the breaker first. The pressure interlock is doing its job." CR>)>)>>
<ROUTINE RECESSES-F ()
	<COND (<VERB? RUB> <TELL "The insulation is warm and slightly spongy, pressed hard at the edges of each shape where tools have been pushed home." CR>)
		(<VERB? SMELL> <TELL "Oil, rubber and warm dust." CR>)
		(<VERB? EXAMINE SEARCH>
		<TELL "Two shapes are cut into the insulation below the protocol.">
		<COND (<AND <IN? ,WRENCH ,WORKSHOP> <NOT <FSET? ,WRENCH ,TOUCHBIT>>> <TELL " A torque wrench fits the long slot.">)
			(T <TELL " The long slot is empty.">)>
		<COND (<AND <IN? ,SPOOL ,WORKSHOP> <NOT <FSET? ,SPOOL ,TOUCHBIT>>> <TELL " A null spool fills the round one.">)
			(T <TELL " The round slot is empty.">)>
		<CRLF> <RTRUE>)>>
<ROUTINE EXAM-AREA-F ()
	<COND (<VERB? RUB> <TELL "The paper sheet on the bed is crisp and unwrinkled. Nobody has lain here since it was changed." CR>)
		(<VERB? CLIMB-ON> <TELL "You sit on the edge of the bed for a moment. Mara glances over, as if about to take your pulse, and does not." CR>)
		(<VERB? EXAMINE SEARCH SMELL> <TELL "The exam bed has been washed with ordinary unscented soap. You remember a fifth patient here, but there is no fifth entry in the log.">
		<COND (<AND <IN? ,SHEARS ,CLINIC> <NOT <FSET? ,SHEARS ,TOUCHBIT>>> <TELL " A pair of ceramic shears lies ready for sterile work.">)>
		<CRLF> <RTRUE>)>>
<ROUTINE STARFIELD-F ()
	<COND (<VERB? LISTEN> <TELL "Nothing comes through the glass. Out there, there is nothing to carry a sound." CR>)
		(<VERB? RUB> <TELL "The dome glass is cold under your palm, and your breath fogs it for a moment around your hand." CR>)
		(<VERB? EXAMINE> <TELL "The stars are points without an atmosphere to soften them. The station's slow rotation changes their position predictably. It is a relief to watch something indifferent to you." CR>)>>
<ROUTINE HARDWARE-F ()
	<COND (<VERB? RUB> <TELL "Four harnesses, four buckles, all cold. You count them twice with your fingers." CR>)
		(<VERB? CLIMB-ON> <TELL "You try one of the four seats. Your shoulders fit between the restraints. You get up again." CR>)
          (<VERB? EXAMINE SEARCH> <TELL "Four physical evacuation restraints, and a passive reflector served by the beacon. A rescue ship can find the reflector without decoding a message. Four places, no fifth." CR>)>>
<ROUTINE V-HINT ("AUX" (STAGE 0))
	<COND (<NOT ,POWER> <SET STAGE 0>)
		(<NOT ,COOLING> <SET STAGE 1>)
		(<NOT ,PROOF> <SET STAGE 2>)
		(<NOT ,CONSENT> <SET STAGE 3>)
		(<NOT ,TERMINATED> <SET STAGE 4>)
		(<NOT ,ISOLATED> <SET STAGE 5>)
		(<IN? ,WAFER ,RECEIVER> <SET STAGE 6>)
		(<NOT ,ORIGIN> <SET STAGE 7>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <SET STAGE 8>)
		(<NOT ,EVAC> <SET STAGE 9>)
		(T <SET STAGE 10>)>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>> <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>
	<COND (<G? ,HINT-LEVEL 2> <DIRECT-HINT>)
		(<EQUAL? ,HINT-LEVEL 1>
			<COND (<EQUAL? .STAGE 0> <TELL "A protection trip does not necessarily mean a broken component." CR>)
				(<EQUAL? .STAGE 1> <TELL "The cooling failure has a mechanical sound, not an electrical one." CR>)
				(<EQUAL? .STAGE 2> <TELL "Find a record that does not depend on anyone's memory." CR>)
				(<EQUAL? .STAGE 3> <TELL "Ivo needs a reason he can examine, not an instruction to stop caring." CR>)
				(<EQUAL? .STAGE 4 5> <TELL "A cut changes where stored energy can go. Give it a safe destination first." CR>)
				(<EQUAL? .STAGE 6 7> <TELL "The receiver's physical contents can be inspected without being played." CR>)
				(<EQUAL? .STAGE 8> <TELL "Containment means preserving the physical sample without giving it a listener." CR>)
				(<EQUAL? .STAGE 9> <TELL "A rescue signal need not be a message." CR>)
				(T <TELL "There is no further mechanical trick. Read the commitments before choosing what you can accept responsibility for." CR>)>)
		(T <TELL "Look at the protocol card, the relevant fitting, or the decision console. Their descriptions identify the required physical operation. Ask for HINT once more for an exact next command." CR>)>>

<ROUTINE SENN-CONFESSION ()
	<COND (,SENN-DISCLOSED <TELL "Senn closes his hands. “The years between nine and thirty-one came from us. I can't tell you which details I supplied. I can tell you who allowed the model to keep running.”" CR>)
		(T <SETG SENN-DISCLOSED T>
			<TELL "“Lena died at nine,” Senn says. “I gave the reconstruction my memories as training material. Not to resurrect her. To test whether a rescue call could rebuild missing information from a listener. Then I heard her grown voice. The experiment supplied the years I never got.” He closes his hands. “I did not stop it.”" CR>)>>
<ROUTINE MARA-SAMPLE ()
	<TELL "Mara keeps her hands away from the wafer. “Storage without playback is safe for us. Custody is a longer promise. At rescue they will want to hear the evidence, and they'll have more authority than we do.” ">
	<COND (,CONSENT <TELL "She nods toward the galley. “Ivo has agreed to leave. Don't confuse that with agreeing to hear it again.”" CR>)
		(T <TELL "“Show Ivo the measured foil before you ask him to leave.”" CR>)>>
<ROUTINE IVO-SAMPLE ()
	<TELL "Ivo studies the unpowered wafer. “An inquiry will ask why we won't let them listen. Our answer will be four people saying they remember five.” ">
	<COND (,CONSENT <TELL "He rubs his knuckle. “I'll stand watch if we preserve it. I want my refusal on the record before somebody asks twice.”" CR>)
		(T <TELL "“Bring me the measured foil. I need something better than that before I agree to leave.”" CR>)>>

<ROUTINE CORE-INTERLOCK-F ()
    <COND (<VERB? KNOCK> <TELL "The door is thick enough to swallow the sound. Your knuckles hurt more than the door does." CR>)
          (<VERB? RUB> <TELL "The steel is cold on this side, colder than the room. Whatever lies beyond is kept very cold indeed." CR>)
          (<VERB? LISTEN> <TELL "Faintly, through the steel, the hum of refrigeration." CR>)
          (<VERB? OPEN>
           <COND (<AND ,PROOF ,ISOLATED> <TELL "The bolt is back. The way into the core is open." CR>)
                 (T <TELL "The bolt holds. You check the flags. "> <PERFORM ,V?READ ,DETAIL-INSPECTION-FLAGS>)>)
          (<VERB? EXAMINE>
           <COND (<AND ,PROOF ,ISOLATED> <TELL "Both inspection flags show white: trace verified and receiver isolated. The bolt has drawn back into its sleeve." CR>)
                 (T <TELL "The bolt crosses two inspection flags. One needs a verified physical trace, the other a disconnected receiver." CR>)>)>>

<ROUTINE FLAGS-DETAIL-F ()
    <COND (<VERB? EXAMINE READ>
           <COND (,PROOF <TELL "The TRACE tab shows white. ">) (T <TELL "A black bar still covers TRACE. ">)>
           <COND (,ISOLATED <TELL "The receiver tab shows white." CR>) (T <TELL "A red line on the receiver tab means the circuit is still live." CR>)>)>>

<ROUTINE GAUGE-DETAIL-F ()
    <COND (<VERB? EXAMINE READ>
           <COND (,POWER <TELL "The needle sits on the single black line for one atmosphere. You can still feel a faint pulse through the glass." CR>) (T <TELL "A needle quivers behind a little round window. Even with the breaker out, the needle stays inside the painted reserve band." CR>)>)>>

<ROUTINE WAFER-CLIPS-F ()
    <COND (<VERB? EXAMINE>
           <COND (<IN? ,WAFER ,RECEIVER> <TELL "The tips bear against the two blank edges of the wafer. They hold it level without touching its face." CR>) (T <TELL "Each tip has a bright contact spot the size of a pinhead. The rest of the jaw is dull." CR>)>)>>

<ROUTINE INDEX-DETAIL-F ()
    <COND (<VERB? EXAMINE READ>
           <SETG ORIGIN T>
           <TELL "Under LENA and SENN ORLOV the cuts are equally sharp. Between them, RESCUE-COMPRESSION is cut in the same small hand." CR>)>>

<ROUTINE RETURN-STAMP-F ()
    <COND (<VERB? READ> <TELL "The return stamp crosses the raised serial. The outer relay stamped the wafer after the serial was struck." CR>)>>

<ROUTINE DETAIL-BUCKLE-F ()
    <COND
		(<VERB? RUB> <TELL "Your thumb finds the dimple without looking. The memory of a smaller hand knowing the same trick has nowhere physical to land." CR>)
		(<VERB? OPEN PUSH UNTIE>
           <COND (<FSET? ,PRSO ,OPENBIT> <TELL "The buckle is already open. The two ends hang loose." CR>)
                 (T <FSET ,PRSO ,OPENBIT>
                  <TELL "You press the lip with your thumb. The tongue slips free and the strap falls loose." CR>)>)
          (<VERB? CLOSE>
           <COND (<FSET? ,PRSO ,OPENBIT> <FCLEAR ,PRSO ,OPENBIT>
                  <TELL "You slide the tongue back into the buckle. It catches with a click." CR>)
                 (T <TELL "The tongue is already fastened." CR>)>)
          (<VERB? EXAMINE>
           <COND (<FSET? ,PRSO ,OPENBIT> <TELL "The tongue hangs free of its slot. You can slide it back in." CR>)
                 (T <TELL "The lip is polished on the side nearest your thumb. You can find the release with your eyes shut." CR>)>)>>

<ROUTINE GRILLE-F ()
    <COND (<VERB? RUB> <TELL "You press the grille flat. The rattle stops under your hand and starts again the moment you let go." CR>)
          (<VERB? LISTEN> <TELL "A loose rattle, and behind it the long breath of air moving up toward the habitat." CR>)>>

<ROUTINE DROPLETS-F ()
    <COND (<VERB? RUB> <PERFORM ,V?RUB ,PORTRAIT> <RTRUE>)>>

<ROUTINE JUNCTION-F ()
    <COND (<VERB? LISTEN> <TELL "The fans, the faint tick of the rail, and somewhere in the station the footsteps of the others. You catch yourself waiting for one more set." CR>)
          (<VERB? RUB> <TELL "The padded wall between the hatches is cool and slightly tacky, scuffed where people push off in a hurry." CR>)>>

<ROUTINE LADDER-F ()
    <COND (<VERB? CLIMB-ON CLIMB-UP CLIMB-FOO>
           <COND (<EQUAL? ,HERE ,HUB> <TELL "The ladder runs up to the cupola and down to the spine." CR>)
                 (<EQUAL? ,HERE ,LAUNCH> <TELL "The ladder goes back down to the junction." CR>)
                 (T <TELL "The ladder climbs up to the junction." CR>)>)
          (<VERB? RUB> <TELL "The rungs are knurled steel, cold, and worn bright in the middle by boots." CR>)>>

<ROUTINE GALLEY-TABLE-F ()
    <COND (<VERB? SMELL> <TELL "Reheated rice, cold coffee and the plastic smell of meal trays." CR>)
          (<VERB? RUB> <TELL "There is a ring of dried coffee in front of each of the four places. You count them twice." CR>)
          (<VERB? EAT DRINK> <TELL "The coffee is stone cold and the rice has dried at the edges. You are not that hungry yet." CR>)>>

<ROUTINE SHELVES-F ()
    <COND (<VERB? SEARCH LOOK-INSIDE> <TELL "Maintenance logs, ration counts, dull years of paperwork. Nothing here mentions anyone you have not already named." CR>)
          (<VERB? SMELL> <TELL "Dry paper and machine oil. It smells reassuringly boring." CR>)>>

<ROUTINE BENCHES-F ()
    <COND (<VERB? RUB> <TELL "The steel is cold and spotless. Someone wiped it down very carefully, perhaps more than once." CR>)
          (<VERB? LOOK-UNDER> <TELL "Cable runs, all labelled in Mara's square hand. None of them leads to the comparator." CR>)>>

<ROUTINE PIPES-F ()
    <COND (<VERB? LISTEN> <COND (,COOLING <TELL "A steady gurgle as coolant moves through them." CR>) (T <TELL "They tick and creak as they warm, with nothing flowing inside." CR>)>)
          (<VERB? RUB> <COND (,COOLING <TELL "Cold enough to make your fingers ache." CR>) (T <TELL "Warm, and getting warmer." CR>)>)>>

<ROUTINE BAY-F ()
    <COND (<VERB? LISTEN> <PERFORM ,V?LISTEN ,BUS> <RTRUE>)
          (<VERB? RUB> <TELL "The conduit is warm where the cable leaves it, and cool a hand's width away." CR>)>>

<ROUTINE SHIELDING-F ()
    <COND (<VERB? CLIMB-ON> <TELL "You sit at the far end of the bench from Senn. The shielding swallows the small sounds you both make, and neither of you hurries to fill the quiet." CR>)
          (<VERB? RUB> <TELL "The shielding is soft and heavy, like a lead apron. It deadens your voice to almost nothing." CR>)
          (<VERB? KNOCK> <TELL "Your knock makes no sound at all. The room was built to keep signals out, or in." CR>)>>


<ROUTINE SUGGEST-ACTIONS () <VX-ANNEX-CHOICES>>

;"Auxiliary deck mechanisms and choices."
;"Asterion's auxiliary decks. Their instruments corroborate the existing
  findings without substituting for them or decoding the wafer."
<GLOBAL VX-MIST-CLOSED <>>
<GLOBAL VX-PRESSURE-KNOWN <>>
<GLOBAL VX-READBACK-OPEN <>>
<GLOBAL VX-TALLY-KNOWN <>>
<GLOBAL VX-OPTICAL-PATH <>>
<GLOBAL VX-RETURN-PROVEN <>>
<GLOBAL VX-CLEAN-HOLD <>>
<GLOBAL VX-LADDER-OPEN <>>
<GLOBAL VX-BOUND-PROOF <>>

<ROUTINE VX-CLOSE-MIST ()
 <COND (,VX-MIST-CLOSED <TELL "The mist is held in the casing. The white tips are still damp." CR>)
       (T <SETG VX-MIST-CLOSED T>
        <TELL "You turn it to SELF-TEST. The drops against the floor slow; at the Root Tray you will be able to hear dripping from the real case, without the circulating spray." CR>)>>

<ROUTINE VX-READ-PRESSURE ()
 <COND (,VX-PRESSURE-KNOWN <TELL "The strip hasn't moved. The pressure stayed within the same two marks." CR>)
       (T <SETG VX-PRESSURE-KNOWN T>
        <TELL "No interpolated trace: the stylus made a runnel you can feel. At the claimed decompression the actual pressure never varied enough to fold a gasket. You copy both reference marks, not the conclusion someone fitted between them." CR>)>>

<ROUTINE VX-OPEN-READBACK ()
 <COND (<NOT ,VX-PRESSURE-KNOWN> <TELL "The interlock labels the cut VERIFIED REFERENCE ONLY. Read the pressure counter first; a guess could preserve the wrong record." CR>)
       (,VX-READBACK-OPEN <TELL "The bar stays up. The reading cut is available both ways." CR>)
       (T <SETG VX-READBACK-OPEN T>
        <TELL "The bar lifts on its dovetail. There is a narrow shortcut to the Time Base through the released reference slot. No power has come on." CR>)>>

<ROUTINE VX-READ-TALLY ()
 <COND (,VX-TALLY-KNOWN <TELL "There are still four physical witness entries, even if you remember a fifth light in the cabin." CR>)
       (T <SETG VX-TALLY-KNOWN T>
        <TELL "Each entry pairs a date with the oxygen volume the sleeper actually drew. One line has a blot instead of a name, but the volume joins the same four traces. You leave the blot as it is." CR>)>>

<ROUTINE VX-SHUNT-READBACK ()
 <COND (<NOT ,TERMINATED> <TELL "You can see the live return on the braid. Terminate the incoming bus in the Receive Relay first. There is nothing safe to read in this state." CR>)
       (,VX-OPTICAL-PATH <TELL "The dummy bridge still takes the return. This path cannot play the sample." CR>)
       (T <SETG VX-OPTICAL-PATH T>
        <TELL "The braid grounds against the dummy bridge. An optical index, and nothing that can be heard, now reaches the Readback Niche." CR>)>>

<ROUTINE VX-LOCK-WITNESS ()
 <COND (<NOT ,VX-OPTICAL-PATH> <TELL "The return could still carry speech to the tray. Ground the braid on the Shield Bench before reading any mark this close to the edge." CR>)
       (,VX-RETURN-PROVEN <TELL "The light still crosses two separable offsets with a single source. Your copy is on paper." CR>)
       (T <SETG VX-RETURN-PROVEN T>
        <TELL "The index reads training first, reconstruction second, outgoing request third. Nothing gets less human in the index; the direction of travel is simply no longer in dispute." CR>)>>

<ROUTINE VX-SCREEN-HOLD ()
 <COND (,VX-CLEAN-HOLD <TELL "The mechanical flag still shows TEST LINE EXCLUDED." CR>)
       (T <SETG VX-CLEAN-HOLD T>
        <TELL "The shutter lowers out of the field. The cargo tray and the return circuit are physically separated. A clean copy can be handled there without crossing the experiment." CR>)>>

<ROUTINE VX-OPEN-LADDER ()
 <COND (,VX-LADDER-OPEN <TELL "The catch is firm. The rung path to the ward is safe both ways." CR>)
       (T <SETG VX-LADDER-OPEN T>
        <TELL "You pull the catch across the spring line and the ladder stops shaking. A shortcut onto the wardrobe service deck opens. It won't make the actual trip to the cold core any safer." CR>)>>

<ROUTINE VX-BIND-PROOF ()
 <COND (<NOT <AND ,VX-PRESSURE-KNOWN ,VX-TALLY-KNOWN ,VX-RETURN-PROVEN ,VX-CLEAN-HOLD>>
        <TELL "You need the independent pressure and sleep observations, the grounded optical index and an isolated cargo tray. Otherwise sealing this packet would hide a dependency." CR>)
       (,VX-BOUND-PROOF <TELL "The independent observations are bound and may travel without a playable sample." CR>)
       (T <SETG VX-BOUND-PROOF T>
        <TELL "The press creases the support slips around the index. The packet names every instrument, so a rescuer needn't trust either your account or a voice to test any part of it." CR>)>>

<ROUTINE VX-GARDEN-CODA ()
 <COND (,VX-BOUND-PROOF
        <TELL "Mara gives the officer the bound pressure, sleep and optical records first. He reads them without asking any of you to remember out loud. Outside the custody room there is finally nothing you have to make the others believe by yourself." CR>)>>

<ROUTINE VX-LATTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It records the change from warm cabin to cold radiation shield over the last twenty hours." CR>)
       (<VERB? READ> <TELL "Four people made five separate heat impressions in the central ring. One moved whenever Senn did, but only after the clocks were corrected." CR>)>>

<ROUTINE VX-CERAM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This was cut from the wall facing the receiving antenna. Its rough face is meant to trap telltale dust." CR>)
       (<VERB? RUB> <TELL "It warms under your finger and holds the mark for three heartbeats. No such print was found on the sample from the nursery." CR>)>>

<ROUTINE VX-SPOOLTURN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fork transmits a turn without producing any electrical signal. It was used on archive casings." CR>)
       (<VERB? SPIN> <TELL "A red tab moves up without a click. The mechanical indicator can be read without ever waking the electronics." CR>)>>

<ROUTINE VX-STENCIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It draws the contour of a hand tool with a knurled grip. It has someone else's inventory underneath." CR>)
       (<VERB? RUB> <TELL "The lower mark becomes clear: the old cutter was replaced with insulated ceramic before Ivo's first chance to enter the relay." CR>)>>

<ROUTINE VX-MASK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fibre is not torn or scorched. The cuff was rolled up to keep it from fouling a nearby switch." CR>)
       (<VERB? SEARCH> <TELL "A work tag has been stitched under both folds. Copper contact live; isolate from the return side, not the doctor's side." CR>)>>

<ROUTINE VX-SURVEYOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Four little weights were used to keep the yard level. A fifth would have to ride most of its weight elsewhere." CR>)
       (<VERB? PUSH> <TELL "The beam stays level with the weight held against its stop. The body readings elsewhere did not omit the heaviest possible extra passenger." CR>)>>

<ROUTINE VX-CLIPJOINT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The jaw is made to hold a forked wire away from any surface that could pick up a signal." CR>)
       (<VERB? OPEN> <TELL "A single old copper strand lies stuck to the underside. A room can be read electronically by a circuit that never meant to live there." CR>)>>

<ROUTINE VX-TRIM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The strip measures structure-borne movement from the outer station, not any voice carried by a receiver." CR>)
       (<VERB? READ> <TELL "One pulse held a bolt in motion long past the end of the recorded incident. The machinery preserved events while memory joined them into a story." CR>)>>

<ROUTINE VX-ROOTS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The root hairs are real, uncharacteristically pale because the lamps have been dimmed to save power." CR>)
       (<VERB? RUB> <TELL "The steady touch goes on feeling cold even when you remember a hand growing warm. At least one kind of evidence can be repeated." CR>)
       (<VERB? LISTEN>
        <COND (,VX-MIST-CLOSED <TELL "Without the circulating spray, individual drops land away from the case, where the fine roots descend." CR>)
              (T <TELL "Through the circulating spray, you can't tell where any single drop lands. There is a cutoff at the Mist Manifold." CR>)>)>>

<ROUTINE VX-CRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each experiment counts both seed and dishes. Nobody is named in the measured sequence." CR>)
       (<VERB? READ> <TELL "The same first leaf was remembered by two people; one had not arrived yet. Only the little card can place it in the seed order." CR>)>>

<ROUTINE VX-SLEEVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The roots and the flowering branch are not the same variety. Both keep their living edge after they are joined." CR>)
       (<VERB? RUB> <TELL "The scar under your thumb is irregular and hard. Nothing about why the flowers were chosen can be learned by reconstructing the scar." CR>)>>

<ROUTINE VX-MIST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The visible shutter admits or excludes mist from the plant case. This circuit is not connected to the speakers." CR>)
       (<VERB? SPIN>  <VX-CLOSE-MIST>)>>

<ROUTINE VX-FOODTAG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The seal carries two separate lots, an old cold one and a warmed replacement." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Beneath the flap is a note from Mara: keep the cold stock until it has been observed twice, not until it matches a report." CR>)>>

<ROUTINE VX-TRAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is empty but not clean. A single translucent grain stays at the bottom after three rinses." CR>)
       (<VERB? OPEN> <TELL "Inside the lid someone has cut four shallow initials. A fifth stroke was started and stopped before you can tell whose it was." CR>)>>

<ROUTINE VX-SOIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It can be moved by hand without opening a valve. The jar beside it shows the actual water, taking no account of the indicated level." CR>)
       (<VERB? PUSH> <TELL "The stem rises as the water falls. Somebody put its flag on the wrong way round. You would not accuse the plant drain of changing its story." CR>)>>

<ROUTINE VX-PERCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The brush was made for hand pollination. It has lost exactly enough bristles to stop reaching the inner flowers." CR>)
       (<VERB? RUB> <TELL "It bends against your glove in about the same way a finger would bend. You don't have to think it is alive to handle it carefully." CR>)>>

<ROUTINE VX-ANTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It tests airflow without touching the intake. The grey on it is dust from the living side, not particulate from the receiver." CR>)
       (<VERB? SEARCH> <TELL "The bottom edge has no lint at all. There was a dry check when only the ducts outside this room were cold." CR>)>>

<ROUTINE VX-SOUND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The vane has no power and cannot have spun since the fan was switched out. Its own movement doesn't explain the sound passing it." CR>)
       (<VERB? LISTEN> <TELL "A burr comes through each time the coolant motor starts. Air moving between rooms isn't the same as a conversation." CR>)>>

<ROUTINE VX-BASTION-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each suit nozzle closes its own seal when disconnected. The metal sleeve carries the date of the last integrity check." CR>)
       (<VERB? MOVE> <TELL "You release the latch just as far as the safety stop. It closes without a hiss, which is why the recorded voice can't be the room pressure failing." CR>)>>

<ROUTINE VX-CASE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The exposed edge has no trough or tear. The lab uses this to distinguish actual compression from an alarm's abstract reading." CR>)
       (<VERB? RUB> <TELL "A soft ring rolls under your thumb and comes back. The actual station seal recovered like this during the incident." CR>)>>

<ROUTINE VX-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Its forks engage the station wall. No memory reconstruction could change the impressions under the read head." CR>)
       (<VERB? READ>  <VX-READ-PRESSURE>)>>

<ROUTINE VX-VALVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It can be pulled to a test notch, but not beyond. The second valve in the coolant well is the live isolation point." CR>)
       (<VERB? MOVE> <TELL "The testing cell draws clean air. The lever strikes a mark stamped with three signatures and a quip from Ivo about the fourth." CR>)>>

<ROUTINE VX-BREATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The dates of four fit checks are printed on the plastic strip beside the mask." CR>)
       (<VERB? RUB> <TELL "The strip takes a smear from your glove. Beneath it someone wrote that Lena found the mask uncomfortable, on a date with no fifth test." CR>)>>

<ROUTINE VX-TRAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The small bar latches over the access slot. It protects the pressure copy from accidental overwrite, not from anyone desperate to read it." CR>)
       (<VERB? PUSH>  <VX-OPEN-READBACK>)>>

<ROUTINE VX-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A routine mark, not a name, is repeatedly sewn into the strap. Somebody repaired the pillow without taking it apart." CR>)
       (<VERB? LOOK-UNDER> <TELL "An older set of needle holes lies underneath. The repair didn't create the first occupant any more than it proved the last one." CR>)>>

<ROUTINE VX-WRITING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The plate carries a deep signature and one shallow tracer line. You can tell which physically pressed on it." CR>)
       (<VERB? READ> <TELL "The shallow line looks like Lena's to you. The longer you believe that, the stranger it is that there is no original on the plate." CR>)>>

<ROUTINE VX-SOUNDCLOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is for hearing assessment, not pressure. There is no speaker in it, although the fabric has a little cavity round each ear." CR>)
       (<VERB? LISTEN> <TELL "You hear your own warm breath stop and start. Through the fabric it could easily sound like someone waiting to talk." CR>)>>

<ROUTINE VX-COINS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The glue has been put on carefully to leave the scratched side readable. Nothing holds it at the centre." CR>)
       (<VERB? RUB> <TELL "The marking runs too far to be an initial. It matches a deck and shift number: somebody was establishing when they were physically here." CR>)>>

<ROUTINE VX-MATTRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It records the shape of sleep and waking against the pressure record. All four rest blocks overlap once." CR>)
       (<VERB? READ> <TELL "You remember standing awake with Lena during that overlap. The chart doesn't accuse anyone; it only makes its repeated shape." CR>)>>

<ROUTINE VX-MARAWASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each quarter was used for a different hand. A note says to leave the empty ones folded when done." CR>)
       (<VERB? OPEN> <TELL "Four marks, and a thumbprint of your own across a fold. Someone was checking a past memory of having left a different pattern." CR>)>>

<ROUTINE VX-INSOCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Hospital issue from stock carried in by Mara. Its toe sticks out where the cuff hasn't dried." CR>)
       (<VERB? RUB> <TELL "Your fingers fit in the toe. Whoever you remember tending here, the sock itself was made to fit any patient." CR>)>>

<ROUTINE VX-OUTLINE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The page uses dates, not names. Witnesses kept it outside the cabin so an observation wouldn't rely on the patient's report." CR>)
       (<VERB? READ>  <VX-READ-TALLY>)>>

<ROUTINE VX-STUTTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The test line ought to transmit one direction only. Heat has loosened a little solder from the plate." CR>)
       (<VERB? RUB> <TELL "Heat is retained on the route labelled RETURN. The reconstruction had at least one physical opportunity to become transmission." CR>)>>

<ROUTINE VX-EDGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It has a front for the etched index and a rear for the information that must not be played." CR>)
       (<VERB? READ> <TELL "The etched marks show two offsets applied to one training phrase, not two separate recordings from two people." CR>)>>

<ROUTINE VX-DIAL2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The screw drive changes which sample arrives first; it cannot add a sample where none is recorded." CR>)
       (<VERB? SPIN> <TELL "One little physical turn rearranges a response around a greeting. It would be easy to give the answer meaning you put there yourself." CR>)>>

<ROUTINE VX-TRIAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The card is one sheet with two turns. A child has drawn an arrow away from the corner." CR>)
       (<VERB? READ> <TELL "The cue asks for a calm voice after the third blink. Whoever spoke it did not mean to tell a stranger that a hull had failed." CR>)>>

<ROUTINE VX-POCHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The little winding detects returns; it does not make a signal. You would not power a rescue call through it." CR>)
       (<VERB? MOVE> <TELL "It releases as far as the safety stop. The opposite light drops twice, so an open decoder could still accept old repetitions." CR>)>>

<ROUTINE VX-MUTE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One end goes to a dummy bridge, not to the power return. The braid was made for safely reading a casing, not a voice." CR>)
       (<VERB? MOVE>  <VX-SHUNT-READBACK>)>>

<ROUTINE VX-SHARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The strip contains separation marks, not the contained signal. Only the optical path could read it without opening the circuit." CR>)
       (<VERB? READ>  <VX-LOCK-WITNESS>)>>

<ROUTINE VX-MEMENTO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is nothing to play in it. The numbering gave each plain description a separate paper identity." CR>)
       (<VERB? OPEN> <TELL "A note in Senn's hand says not machine record or patient voice, but 'The thing I most wanted to hear.' The top of the page has been clipped off." CR>)>>

<ROUTINE VX-WIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This is a physical signal flag for a rescue ship. It can't be pulsed in the same band as the monitor." CR>)
       (<VERB? RUB> <TELL "The ribbon is cold and unmarked. A knotted part will be visible through a lens without anybody's electronics having to guess what it said." CR>)>>

<ROUTINE VX-CRANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It puts a safety flag into the beam physically. It is not a substitute for pushing the actual rendezvous beacon in the cupola." CR>)
       (<VERB? SPIN> <TELL "The lowered blade opens up a white sector in the view. Whoever meets the station will see a clean patch before seeing a signal." CR>)>>

<ROUTINE VX-CARGO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The saddle can hold a sealed archive without opening it. There is no induction coil in it." CR>)
       (<VERB? MOVE> <TELL "It slides into a protected groove. The archive could travel as material evidence without ever making a sound." CR>)>>

<ROUTINE VX-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shutter protects the clean cargo hold from test-loop signals. A mechanical flag shows which side is isolated." CR>)
       (<VERB? CLOSE>  <VX-SCREEN-HOLD>)>>

<ROUTINE VX-FLAG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The first line is plain directions for accepting sealed cargo. It is not a description of what to expect to hear." CR>)
       (<VERB? READ> <TELL "A second line asks the custody officer to contact the physician before asking the crew to tell the story aloud." CR>)>>

<ROUTINE VX-LIBRAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The punch stamps one line on the cargo tag. The station did not use it for ordinary letters." CR>)
       (<VERB? PUSH> <TELL "The clean tag comes out dated and blank except for an instruction: KEEP UNPLAYED. It could stay true even on a morning you remembered differently." CR>)>>

<ROUTINE VX-RISER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The catch releases a plain mechanical shortcut from the ladder to the medical side. It doesn't open the Cold Core interlock." CR>)
       (<VERB? MOVE>  <VX-OPEN-LADDER>)>>

<ROUTINE VX-VEST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It has four signature holes. Beside them the line reads cargo accepted by hand." CR>)
       (<VERB? READ> <TELL "The spare line is neither a person slot nor an invitation to guess. Whatever you send may cross without somebody having to call it alive." CR>)>>

<ROUTINE VX-OBS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This instrument recorded structure heat before the returning signal. It has no electrical pickup at all." CR>)
       (<VERB? SEARCH> <TELL "Its chart shows four periodic heat sources and a fifth very smooth region that only appears after processing. The smooth part isn't a body." CR>)>>

<ROUTINE VX-NUMBERS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The index assigns numbers to alterations and gives descriptions separate from claims of loss." CR>)
       (<VERB? READ> <TELL "The page bearing the fifth number is for a recovered voice test. It does not identify a living crew member or their absence." CR>)>>

<ROUTINE VX-SILVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The exposed side is black except for a low pale line. It isn't hard to see one more body in the repeat dots where a shadow should be." CR>)
       (<VERB? RUB> <TELL "The dot pattern smears under your glove. Those marks arrived after development. The four standing marks under them stay clear." CR>)>>

<ROUTINE VX-STILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The peg measures the opening for a cold packet. It would still admit too much heat if abandoned at its full possible travel." CR>)
       (<VERB? PUSH> <TELL "The latch stops at the old peg. The exposed beam never crosses the position of the packet." CR>)>>

<ROUTINE VX-ASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The case contains paper, no components. You can read records of proof without using the instrument they refer to." CR>)
       (<VERB? OPEN> <TELL "The top slip says the archive may contain suffering; it does not say the archive may be played for convenience." CR>)>>

<ROUTINE VX-SHUTTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This pin takes a rubbing of a passive surface. It can't make the optical read head transmit a signal." CR>)
       (<VERB? PUSH> <TELL "The pin presses a thin grey line into the carrier. Someone can hold an account without holding the machine it happened in." CR>)>>

<ROUTINE VX-GUARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a scratch marking which way to face a sealed object. Every observer can check the same scratch by hand." CR>)
       (<VERB? RUB> <TELL "Under the dust there is a groove, then four short marks. Someone wanted the reading to be done together, not just repeated." CR>)>>

<ROUTINE VX-TRANSFER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It closes a paper proof around supporting slips. The press touches no wafer. What survives in this package need not be replayable." CR>)
       (<VERB? PUSH>  <VX-BIND-PROOF>)>>

<ROUTINE VX-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,VX-LATTICE>
  <CHOICE "silent-vector.annex.lattice.examine" "Examine the joint card" "examine joint card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.lattice.act" "Read the joint card" "read joint card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.lattice.sw" "Go to Habitat Junction" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.lattice.east" "Go to Ceramic Yard" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.lattice.south" "Go to Switch Dressing" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CERAM>
  <CHOICE "silent-vector.annex.ceram.examine" "Examine the ceramic sample" "examine ceramic sample" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.ceram.act" "Touch the ceramic sample" "touch ceramic sample" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.ceram.west" "Go to Thermal Lattice" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ceram.north" "Go to Jig Loft" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SPOOLTURN>
  <CHOICE "silent-vector.annex.spoolturn.examine" "Examine the adjusting fork" "examine adjusting fork" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.spoolturn.act" "Turn the adjusting fork" "turn adjusting fork" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.spoolturn.south" "Go to Ceramic Yard" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.spoolturn.west" "Go to Tool Audit" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.spoolturn.north" "Go to Root Tray" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-STENCIL>
  <CHOICE "silent-vector.annex.stencil.examine" "Examine the audit stencil" "examine audit stencil" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stencil.act" "Rub the audit stencil" "rub audit stencil" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stencil.east" "Go to Jig Loft" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stencil.west" "Go to Switch Dressing" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stencil.south" "Go to Crop Record" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MASK>
  <CHOICE "silent-vector.annex.mask.examine" "Examine the orange sleeve" "examine orange sleeve" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mask.act" "Search the orange sleeve" "search orange sleeve" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mask.east" "Go to Tool Audit" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mask.south" "Go to Balance Bay" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mask.north" "Go to Thermal Lattice" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SURVEYOR>
  <CHOICE "silent-vector.annex.surveyor.examine" "Examine the balance weight" "examine balance weight" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.surveyor.act" "Push the balance weight" "push balance weight" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.surveyor.north" "Go to Switch Dressing" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.surveyor.west" "Go to Fine Fittings" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CLIPJOINT>
  <CHOICE "silent-vector.annex.clipjoint.examine" "Examine the insulating clip" "examine insulating clip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.clipjoint.act" "Open the insulating clip" "open insulating clip" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.clipjoint.east" "Go to Balance Bay" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.clipjoint.north" "Go to Anchor Test" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.clipjoint.west" "Go to Air Plenum Lobby" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRIM>
  <CHOICE "silent-vector.annex.trim.examine" "Examine the motion pointer" "examine motion pointer" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trim.act" "Read the motion pointer" "read motion pointer" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trim.south" "Go to Fine Fittings" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.trim.north" "Go to Handwriting Booth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ROOTS>
  <CHOICE "silent-vector.annex.roots.examine" "Examine the root tray" "examine root tray" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.roots.act" "Touch the root tray" "touch root tray" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.roots.north" "Go to Galley" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.roots.west" "Go to Crop Record" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.roots.south" "Go to Jig Loft" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CRESS>
  <CHOICE "silent-vector.annex.cress.examine" "Examine the crop card" "examine crop card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.cress.act" "Read the crop card" "read crop card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.cress.east" "Go to Root Tray" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cress.south" "Go to Cradled Orchard" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cress.north" "Go to Tool Audit" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SLEEVE>
  <CHOICE "silent-vector.annex.sleeve.examine" "Examine the graft sleeve" "examine graft sleeve" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.sleeve.act" "Rub the graft sleeve" "rub graft sleeve" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.sleeve.north" "Go to Crop Record" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sleeve.east" "Go to Mist Manifold" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MIST>
  <CHOICE "silent-vector.annex.mist.examine" "Examine the mist dial" "examine mist dial" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mist.act" "Turn the mist dial" "turn mist dial" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mist.west" "Go to Cradled Orchard" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mist.south" "Go to Dry Seed Vault" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mist.east" "Go to Plant Drain" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-FOODTAG>
  <CHOICE "silent-vector.annex.foodtag.examine" "Examine the seed seal" "examine seed seal" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.foodtag.act" "Look behind the seed seal" "look behind seed seal" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.foodtag.north" "Go to Mist Manifold" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.foodtag.east" "Go to Lunch Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRAY>
  <CHOICE "silent-vector.annex.tray.examine" "Examine the rice tin" "examine rice tin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.tray.act" "Open the rice tin" "open rice tin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.tray.west" "Go to Dry Seed Vault" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.tray.north" "Go to Plant Drain" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.tray.east" "Go to Bored Ring" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOIL>
  <CHOICE "silent-vector.annex.soil.examine" "Examine the float stem" "examine float stem" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.soil.act" "Push the float stem" "push float stem" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.soil.south" "Go to Lunch Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soil.east" "Go to Pollination Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soil.west" "Go to Mist Manifold" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-PERCH>
  <CHOICE "silent-vector.annex.perch.examine" "Examine the little brush" "examine little brush" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.perch.act" "Touch the little brush" "touch little brush" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.perch.west" "Go to Plant Drain" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.perch.east" "Go to Unpowered Duct" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.perch.north" "Go to First Rehearsal Berth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ANTER>
  <CHOICE "silent-vector.annex.anter.examine" "Examine the lint pad" "examine lint pad" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.anter.act" "Search the lint pad" "search lint pad" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.anter.south" "Go to Service Spine" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.north" "Go to Unpowered Duct" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.east" "Go to Fine Fittings" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.west" "Go to Suit Service" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOUND>
  <CHOICE "silent-vector.annex.sound.examine" "Examine the unpowered vane" "examine unpowered vane" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.sound.act" "Listen to the unpowered vane" "listen to unpowered vane" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.sound.south" "Go to Air Plenum Lobby" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sound.east" "Go to Suit Service" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sound.west" "Go to Pollination Bench" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-BASTION>
  <CHOICE "silent-vector.annex.bastion.examine" "Examine the umbilical nozzle" "examine umbilical nozzle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.bastion.act" "Pull the umbilical nozzle" "pull umbilical nozzle" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.bastion.west" "Go to Unpowered Duct" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bastion.north" "Go to Seal Laboratory" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bastion.east" "Go to Air Plenum Lobby" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CASE>
  <CHOICE "silent-vector.annex.case.examine" "Examine the reference gasket" "examine reference gasket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.case.act" "Touch the reference gasket" "touch reference gasket" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.case.south" "Go to Suit Service" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.case.west" "Go to Pressure Recorder" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.case.east" "Go to Dry Manifold" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-COUNTER>
  <CHOICE "silent-vector.annex.counter.examine" "Examine the mechanical counter" "examine mechanical counter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.counter.act" "Read the mechanical counter" "read mechanical counter" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.counter.east" "Go to Seal Laboratory" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.counter.north" "Go to Dry Manifold" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.counter.west" "Go to Return Test Booth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-VALVE>
  <CHOICE "silent-vector.annex.valve.examine" "Examine the drain lever" "examine drain lever" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.valve.act" "Pull the drain lever" "pull drain lever" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.valve.south" "Go to Pressure Recorder" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.valve.east" "Go to Mask Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.valve.west" "Go to Seal Laboratory" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-BREATH>
  <CHOICE "silent-vector.annex.breath.examine" "Examine the breathing mask" "examine breathing mask" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.breath.act" "Rub the breathing mask" "rub breathing mask" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.breath.west" "Go to Dry Manifold" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.breath.east" "Go to Pressure Hatch Step" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.breath.north" "Go to Med Prep Alcove" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRAP>
  <CHOICE "silent-vector.annex.trap.examine" "Examine the interlock bar" "examine interlock bar" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trap.act" "Push the interlock bar" "push interlock bar" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trap.west" "Go to Mask Shelf" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-READBACK-OPEN <CHOICE "silent-vector.annex.trap.north" "Go to Time Base" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-BED>
  <CHOICE "silent-vector.annex.bed.examine" "Examine the stitched strip" "examine stitched strip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.bed.act" "Look under the stitched strip" "look under stitched strip" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.bed.west" "Go to Clinic" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.east" "Go to Handwriting Booth" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.south" "Go to Pollination Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.north" "Go to Sleep Chart Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-WRITING>
  <CHOICE "silent-vector.annex.writing.examine" "Examine the signature plate" "examine signature plate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.writing.act" "Read the signature plate" "read signature plate" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.writing.west" "Go to First Rehearsal Berth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.north" "Go to Padded Locker" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.south" "Go to Anchor Test" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.east" "Go to Loss Index" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOUNDCLOTH>
  <CHOICE "silent-vector.annex.soundcloth.examine" "Examine the padded hood" "examine padded hood" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.soundcloth.act" "Listen to the padded hood" "listen to padded hood" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.soundcloth.south" "Go to Handwriting Booth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soundcloth.east" "Go to Collector's Wall" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-COINS>
  <CHOICE "silent-vector.annex.coins.examine" "Examine the scratched coin" "examine scratched coin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.coins.act" "Rub the scratched coin" "rub scratched coin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.coins.west" "Go to Padded Locker" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.coins.south" "Go to Sleep Chart Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.coins.east" "Go to Readback Niche" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MATTRESS>
  <CHOICE "silent-vector.annex.mattress.examine" "Examine the sleep chart" "examine sleep chart" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mattress.act" "Read the sleep chart" "read sleep chart" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mattress.north" "Go to Collector's Wall" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mattress.east" "Go to Med Prep Alcove" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mattress.south" "Go to First Rehearsal Berth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MARAWASH>
  <CHOICE "silent-vector.annex.marawash.examine" "Examine the dated blotter" "examine dated blotter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.marawash.act" "Open the dated blotter" "open dated blotter" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.marawash.west" "Go to Sleep Chart Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.marawash.north" "Go to Under the Ward" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.marawash.south" "Go to Mask Shelf" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-INSOCK>
  <CHOICE "silent-vector.annex.insock.examine" "Examine the patient sock" "examine patient sock" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.insock.act" "Touch the patient sock" "touch patient sock" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.insock.south" "Go to Med Prep Alcove" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.insock.east" "Go to Observation Seat" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-OUTLINE>
  <CHOICE "silent-vector.annex.outline.examine" "Examine the observation tally" "examine observation tally" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.outline.act" "Read the observation tally" "read observation tally" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.outline.west" "Go to Under the Ward" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-LADDER-OPEN <CHOICE "silent-vector.annex.outline.south" "Go to Unpowered Ladder" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-STUTTER>
  <CHOICE "silent-vector.annex.stutter.examine" "Examine the cutback diode" "examine cutback diode" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stutter.act" "Touch the cutback diode" "touch cutback diode" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stutter.west" "Go to Receive Relay" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stutter.north" "Go to Foil Reader" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stutter.east" "Go to Pressure Recorder" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-EDGE>
  <CHOICE "silent-vector.annex.edge.examine" "Examine the foil cassette" "examine foil cassette" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.edge.act" "Read the foil cassette" "read foil cassette" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.edge.south" "Go to Return Test Booth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.edge.east" "Go to Time Base" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.edge.north" "Go to Manual Signal Reach" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-DIAL2>
  <CHOICE "silent-vector.annex.dial2.examine" "Examine the phase dial" "examine phase dial" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.dial2.act" "Turn the phase dial" "turn phase dial" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.dial2.west" "Go to Foil Reader" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.dial2.east" "Go to Training Haul" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-READBACK-OPEN <CHOICE "silent-vector.annex.dial2.south" "Go to Pressure Hatch Step" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
  <CHOICE "silent-vector.annex.dial2.north" "Go to Shield Bench" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRIAL>
  <CHOICE "silent-vector.annex.trial.examine" "Examine the hinged cue card" "examine hinged cue card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trial.act" "Read the hinged cue card" "read hinged cue card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trial.west" "Go to Time Base" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.trial.south" "Go to Pickup Drawer" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-POCHE>
  <CHOICE "silent-vector.annex.poche.examine" "Examine the passive pickup" "examine passive pickup" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.poche.act" "Pull the passive pickup" "pull passive pickup" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.poche.north" "Go to Training Haul" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.poche.east" "Go to Shield Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MUTE>
  <CHOICE "silent-vector.annex.mute.examine" "Examine the grounding braid" "examine grounding braid" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mute.act" "Pull the grounding braid" "pull grounding braid" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mute.west" "Go to Pickup Drawer" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.north" "Go to Readback Niche" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.ne" "Go to Bored Ring" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.south" "Go to Time Base" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SHARD>
  <CHOICE "silent-vector.annex.shard.examine" "Examine the readback strip" "examine readback strip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.shard.act" "Read the readback strip" "read readback strip" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.shard.south" "Go to Shield Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.east" "Go to Envelope Test" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.west" "Go to Collector's Wall" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.ne" "Go to Capsule Rack" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MEMENTO>
  <CHOICE "silent-vector.annex.memento.examine" "Examine the numbered envelope" "examine numbered envelope" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.memento.act" "Open the numbered envelope" "open numbered envelope" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.memento.west" "Go to Readback Niche" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.memento.south" "Go to Passive Evidence Press" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-WIND>
  <CHOICE "silent-vector.annex.wind.examine" "Examine the signal ribbon" "examine signal ribbon" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.wind.act" "Touch the signal ribbon" "touch signal ribbon" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.wind.down" "Go to Launch Cupola" "down" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.wind.north" "Go to Beacon Winch" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.wind.south" "Go to Foil Reader" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CRANK>
  <CHOICE "silent-vector.annex.crank.examine" "Examine the hand crank" "examine hand crank" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.crank.act" "Turn the hand crank" "turn hand crank" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.crank.south" "Go to Manual Signal Reach" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.crank.east" "Go to Capsule Rack" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CARGO>
  <CHOICE "silent-vector.annex.cargo.examine" "Examine the retaining collar" "examine retaining collar" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.cargo.act" "Pull the retaining collar" "pull retaining collar" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.cargo.west" "Go to Beacon Winch" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.south" "Go to Cargo Console" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.sw" "Go to Readback Niche" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.north" "Go to Transfer Vestibule" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-LATCH>
  <CHOICE "silent-vector.annex.latch.examine" "Examine the cargo shutter" "examine cargo shutter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.latch.act" "Close the cargo shutter" "close cargo shutter" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.latch.north" "Go to Capsule Rack" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.latch.east" "Go to Write-only Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.latch.south" "Go to Isolated Storage" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-FLAG>
  <CHOICE "silent-vector.annex.flag.examine" "Examine the transfer card" "examine transfer card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.flag.act" "Read the transfer card" "read transfer card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.flag.west" "Go to Cargo Console" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.flag.north" "Go to Stores Flagging" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-LIBRAR>
  <CHOICE "silent-vector.annex.librar.examine" "Examine the stores punch" "examine stores punch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.librar.act" "Push the stores punch" "push stores punch" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.librar.south" "Go to Write-only Shelf" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.librar.east" "Go to Unpowered Ladder" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-RISER>
  <CHOICE "silent-vector.annex.riser.examine" "Examine the safety catch" "examine safety catch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.riser.act" "Pull the safety catch" "pull safety catch" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.riser.west" "Go to Stores Flagging" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.riser.south" "Go to Transfer Vestibule" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-LADDER-OPEN <CHOICE "silent-vector.annex.riser.north" "Go to Observation Seat" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-VEST>
  <CHOICE "silent-vector.annex.vest.examine" "Examine the manifest plate" "examine manifest plate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.vest.act" "Read the manifest plate" "read manifest plate" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.vest.north" "Go to Unpowered Ladder" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.vest.south" "Go to Capsule Rack" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.vest.east" "Go to Passive Evidence Press" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-OBS>
  <CHOICE "silent-vector.annex.obs.examine" "Examine the witness cylinder" "examine witness cylinder" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.obs.act" "Search the witness cylinder" "search witness cylinder" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.obs.south" "Go to Physical Archive" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.north" "Go to Loss Index" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.west" "Go to Lunch Bench" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.sw" "Go to Shield Bench" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.east" "Go to Calibration Gate" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-NUMBERS>
  <CHOICE "silent-vector.annex.numbers.examine" "Examine the accession fold" "examine accession fold" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.numbers.act" "Read the accession fold" "read accession fold" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.numbers.south" "Go to Bored Ring" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.numbers.east" "Go to Photo Dark" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.numbers.west" "Go to Handwriting Booth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SILVER>
  <CHOICE "silent-vector.annex.silver.examine" "Examine the silver print" "examine silver print" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.silver.act" "Rub the silver print" "rub silver print" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.silver.west" "Go to Loss Index" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.silver.south" "Go to Calibration Gate" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-STILE>
  <CHOICE "silent-vector.annex.stile.examine" "Examine the calibration latch" "examine calibration latch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stile.act" "Push the calibration latch" "push calibration latch" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stile.north" "Go to Photo Dark" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stile.east" "Go to Isolated Storage" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stile.west" "Go to Bored Ring" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ASH>
  <CHOICE "silent-vector.annex.ash.examine" "Examine the insulated tin" "examine insulated tin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.ash.act" "Open the insulated tin" "open insulated tin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.ash.west" "Go to Calibration Gate" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ash.south" "Go to Record Cut" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ash.north" "Go to Cargo Console" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SHUTTER>
  <CHOICE "silent-vector.annex.shutter.examine" "Examine the write pin" "examine write pin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.shutter.act" "Push the write pin" "push write pin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.shutter.north" "Go to Isolated Storage" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shutter.east" "Go to Opposite Observation" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shutter.west" "Go to Passive Evidence Press" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-GUARD>
  <CHOICE "silent-vector.annex.guard.examine" "Examine the evidence shelf" "examine evidence shelf" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.guard.act" "Touch the evidence shelf" "touch evidence shelf" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.guard.west" "Go to Record Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.guard.north" "Go to Passive Evidence Press" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRANSFER>
  <CHOICE "silent-vector.annex.transfer.examine" "Examine the packet press" "examine packet press" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.transfer.act" "Push the packet press" "push packet press" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.transfer.south" "Go to Opposite Observation" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.north" "Go to Envelope Test" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.west" "Go to Transfer Vestibule" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.east" "Go to Record Cut" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>

;"A disused, isolated test cell lies below the ward, not on a live receive line."

<GLOBAL SV-SHUTTER-CLOSED <>>
<GLOBAL SV-EQUALIZED <>>
<GLOBAL SV-TREADWAY-OPEN <>>

<ROUTINE SV-LOBBY-GRILLE-F ()
 <COND (<VERB? LISTEN> <TELL "Dry air goes on through the main grille. A thinner note comes from the branch that drops into the Manometer Walk." CR>)
       (<VERB? EXAMINE SEARCH> <TELL "Dust feathers point both ways at the junction of the two ducts. The lower branch is marked WARD PRESSURE CUT." CR>)
       (<VERB? RUB> <TELL "At its lower edge the metal is cold enough to nip." CR>)>>

<ROUTINE SV-GAUGE-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <COND (,SV-EQUALIZED <TELL "Both needles point to CABIN. Their twins tremble together, as if they were drawn on the same piece of glass." CR>)
              (,SV-SHUTTER-CLOSED <TELL "WARD is steady at CABIN. TEST CELL still points to LOW. The shut return holds it there until you draw the bypass." CR>)
              (T <TELL "WARD rests at CABIN. TEST CELL holds at LOW. The legend reads: CLOSE RETURN. DRAW BYPASS. RELEASE WALK." CR>)>)
       (<VERB? RUB> <TELL "A fingernail leaves a clear line through the dust; the needles do not move." CR>)>>

<ROUTINE SV-HANDRAIL-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "The paint wore away under the rail, not on top of it. Somebody waited here with their fingers curled underneath." CR>)
       (<VERB? RUB> <TELL "You curl your hand beneath the rail. The bare patch is exactly where your nails reach." CR>)
       (<VERB? MOVE PUSH> <TELL "The fasteners hold. This isn't one of the controls." CR>)>>

<ROUTINE SV-GLAZING-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "A fleck of lint has caught between the panes. Its shadow shifts when you shift; the fleck does not." CR>)
       (<VERB? LISTEN> <TELL "You can hear the pipes at your back. Nothing carries a sound across the evacuated gap." CR>)
       (<VERB? OPEN PUSH> <TELL "There is no handle on either pane. This is a window onto the insulation gap, not a route through it." CR>)
       (<VERB? RUB> <TELL "Your sleeve wipes off its own breath print, leaving the fleck in the sealed gap exactly where it was." CR>)>>

<ROUTINE SV-SHUTTER-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <COND (,SV-SHUTTER-CLOSED <TELL "The shutter's bright edge is seated flush. The separate bypass handle can admit cabin air into the closed test cell." CR>)
              (T <TELL "The shutter is open to the dry return. Its lip is marked CLOSE BEFORE DRAWING BYPASS." CR>)>)
       (<VERB? LISTEN>
        <COND (,SV-SHUTTER-CLOSED <TELL "No air passes the closed shutter." CR>)
              (T <TELL "A thin continuous note. It goes down the exhaust, never through the ward." CR>)>)
       (<VERB? CLOSE PUSH>
        <COND (,SV-SHUTTER-CLOSED <TELL "It is already seated." CR>)
              (T <SETG SV-SHUTTER-CLOSED T> <TELL "The edge seats and the thin note stops. No air is entering the test cell yet." CR>)>)
       (<VERB? OPEN MOVE>
        <COND (<NOT ,SV-SHUTTER-CLOSED> <TELL "The return is already open." CR>)
              (,SV-TREADWAY-OPEN <TELL "The shutter is mechanically locked while the treadway is down. Raise it at either end first." CR>)
              (T <SETG SV-SHUTTER-CLOSED <>> <SETG SV-EQUALIZED <>>
                 <TELL "The dry return draws the test cell down again. The thin note starts well before you let go of the shutter." CR>)>)>>

<ROUTINE SV-BYPASS-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "The ribbed handle draws ONE CABIN CHARGE into the little test cell. It springs home by itself." CR>)
       (<VERB? MOVE TURN SPIN>
        <COND (<NOT ,SV-SHUTTER-CLOSED> <TELL "It travels half an inch and stops; cabin air can't enter while the return shutter is open." CR>)
              (,SV-EQUALIZED <TELL "No hiss this time. The force on both sides is already equal." CR>)
              (T <SETG SV-EQUALIZED T>
                 <TELL "The handle kicks back into your palm. A hiss runs along the pipe and fades. Somewhere past the north wall, metal lifts without striking anything." CR>)>)
       (<VERB? PUSH> <TELL "The handle is already spring-loaded inward. Put a finger behind the rib and draw it toward you." CR>)>>

<ROUTINE SV-TONGUE-F ()
 <COND (<VERB? EXAMINE SEARCH LISTEN>
        <COND (,SV-SHUTTER-CLOSED <TELL "The brass tongue lies still. You could draw a line along its edge." CR>)
              (T <TELL "The brass tongue makes the note you heard in the grille above. You can see it flutter at the return outlet." CR>)>)
       (<VERB? RUB PUSH> <TELL "The grille over the mouth is too fine for a finger. The shutter in the recess is the way to stop the flutter." CR>)>>

<ROUTINE SV-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "A treadway can fold into the gap here. The red pawl is on your side of the frame. ">
        <COND (,SV-TREADWAY-OPEN <TELL "The plate lies flat, and the ward is north across it.">)
              (T <TELL "The plate is upright and blocks the way north.">)>
        <TELL " South is the relief recess." CR> <RTRUE>)>>

<ROUTINE SV-WARD-LOCK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Below the clinic a contact strip runs past the manual ward release. There is a hand's breadth of good wall below it, scrubbed without taking out the scratches. East is the clinic. ">
        <COND (,SV-TREADWAY-OPEN <TELL "The treadway lies flat to the south.">)
              (T <TELL "The way south stands folded across its frame.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE SV-PAWL-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <COND (,SV-TREADWAY-OPEN <TELL "The pawl has caught the plate flat. PUSH the control to raise the plate again." CR>)
              (,SV-EQUALIZED <TELL "The pressure pin has risen out of the catch. You can pull the control and let the plate down." CR>)
              (T <TELL "A pressure pin passes through the catch. You can't draw it until the gauges agree." CR>)>)
       (<VERB? OPEN MOVE>
        <COND (,SV-TREADWAY-OPEN <TELL "The plate is already down." CR>)
              (<NOT ,SV-EQUALIZED> <TELL "The pressure pin holds. The bypass and return shutter in the relief recess control the load on it." CR>)
              (T <SETG SV-TREADWAY-OPEN T>
                 <TELL "The plate folds under its own weight. It comes to rest on stops on both walls, with no spring left in it." CR>)>)
       (<VERB? CLOSE PUSH>
        <COND (<NOT ,SV-TREADWAY-OPEN> <TELL "The plate is already upright." CR>)
              (T <SETG SV-TREADWAY-OPEN <>>
                 <TELL "The counterweight lifts the plate until it catches upright. The pressure hasn't changed." CR>)>)>>

<ROUTINE SV-DIAPHRAGM-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "Two faint chalk rings show how far the rubber swells at a pressure difference. It lies slack between both marks now." CR>)
       (<VERB? LISTEN> <TELL "A heel strike rings from the plate. The slack rubber right below it stays quiet." CR>)
       (<VERB? RUB PUSH> <TELL "The rail keeps your fingers out of the fold when the skin moves." CR>)>>

<ROUTINE SV-CONTACT-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <TELL "At first the yellow mark has the size of the hand you remember holding. Then you see the fixture width stamped beside it: TEST CONTACT, FOUR FINGERS. All four dark lines end at the same shallow screw heads." CR>)
       (<VERB? RUB>
        <TELL "Your fingers are warmer than the strip. The four marks are shallow because the screws, not skin, pressed into it." CR>)
       (<VERB? TAKE> <TELL "The strip is pinned flush through the four screw holes. You can inspect it without peeling it off." CR>)>>
