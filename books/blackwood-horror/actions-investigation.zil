<GLOBAL BLACKWOOD-TRANSFER-READ <>>
<GLOBAL BLACKWOOD-ASH-IDENTIFIED <>>
<GLOBAL BLACKWOOD-RETURN-KNOWN <>>
<GLOBAL BLACKWOOD-ORDER-READ <>>
<GLOBAL BLACKWOOD-RETURN-SET <>>
<GLOBAL BLACKWOOD-MONITOR-SET <>>
<GLOBAL BLACKWOOD-REEL-HEARD <>>
<GLOBAL BLACKWOOD-VALE-IDENTIFIED <>>
<GLOBAL BLACKWOOD-STATEMENT-SHOWN <>>

<ROUTINE BLACKWOOD-TRANSFER-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-TRANSFER-READ T>
		<TELL "Transfer slip, 1 November 1952. Patient 189 requested discharge. The request went to intake for a second signature. Under 'Admission reference' someone inked a black triangle, then blotted out the number beside it." CR>)>>

<ROUTINE BLACKWOOD-ROUTING-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "The board gives the order in which staff filed things: admission reference in the ledger, ward receipt in the index. Any paper the director disputed went to the reading room. Someone has underlined 'retain a copy'." CR>)>>

<ROUTINE BLACKWOOD-ADMISSION-F ()
	<COND (<VERB? READ EXAMINE>
		<COND (,BLACKWOOD-TRANSFER-READ
			<SETG BLACKWOOD-ASH-IDENTIFIED T>
			<TELL "The black triangle on the transfer slip matches the margin entry for 1 November. Patient 189 was filed as ASH after the discharge request. In smaller writing: 'Ward receipt under alias. Keep the receipt out of his file.'" CR>)
		      (T <TELL "The ledger lists hundreds of dates. Some entries have triangles beside them instead of names. You need a transfer reference to know which one to follow." CR>)>)>>

<ROUTINE BLACKWOOD-INDEX-F ()
	<COND (<VERB? EXAMINE>
		<TELL "The index runs from ACRE to YEW. The cards cover the same year over and over. The routing board in the annex might explain what to search for." CR>)
	      (<VERB? SEARCH LOOK-INSIDE OPEN>
		<COND (<NOT ,BLACKWOOD-ASH-IDENTIFIED>
			<TELL "You try the patient numbers and dates. Neither is a heading. A ward receipt would have been filed under the alias in " THE ,BLACKWOOD-ADMISSION-LEDGER ,PERIOD>)
		      (<FSET? ,BLACKWOOD-WARD-RECEIPT ,INVISIBLE>
			<FCLEAR ,BLACKWOOD-WARD-RECEIPT ,INVISIBLE>
			<THIS-IS-IT ,BLACKWOOD-WARD-RECEIPT>
			<TELL "Under ASH, the divider is empty except for a ward receipt folded into its base. You loosen the paper so you can reach it." CR>)
		      (T <TELL "The ASH divider is empty now. There was only one receipt." CR>)>)>>

<ROUTINE BLACKWOOD-RECEIPT-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-RETURN-KNOWN T>
		<TELL "ASH was sent to the chapel with the witness return set to HOLD. Vale has scratched an instruction on the back: 'Switchroom beyond hydrotherapy. Turn the return selector one click back from HOLD, then open the service hatch. Follow the return line.' The seal on the receipt names Mordecai as the person who received the patient." CR>)>>

<ROUTINE BLACKWOOD-BLOTTER-F ()
	<COND (<VERB? EXAMINE SEARCH LOOK-UNDER MOVE>
		<COND (<FSET? ,BLACKWOOD-CARBON-ORDER ,INVISIBLE>
			<FCLEAR ,BLACKWOOD-CARBON-ORDER ,INVISIBLE>
			<THIS-IS-IT ,BLACKWOOD-CARBON-ORDER>
			<TELL "The seam lifts. A sheet of carbon paper has been tucked under the blotter. It is a copy of an order." CR>)
		      (T <TELL "You lift the seam again. There is room for a single sheet." CR>)>)>>

<ROUTINE BLACKWOOD-ORDER-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-ORDER-READ T>
		<TELL "Mordecai's order calls the transfer voluntary. A second hand has corrected the carbon: 'I heard the refusal. The patient asked to leave twice. I kept a separate statement.' It is signed A. Vale, night duty. The date matches the transfer." CR>)>>

<ROUTINE BLACKWOOD-SERVICE-TAG-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "The tag tells laundry staff to keep clear of the north switchroom. The service hatch there is tied to the return selector. Only the wing's ward receipt tells staff which setting will release it." CR>)>>

<ROUTINE BLACKWOOD-SWITCHROOM-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "This is the service switchroom. The return selector clicks slightly whenever the pipes shudder.">
		<COND (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL " The open service hatch leads east to the cable gallery.">)
		      (T <TELL " A service hatch is shut in the east wall.">)>
		<TELL " The linen landing is back south." CR>)>>

<ROUTINE BLACKWOOD-SELECTOR-F ()
	<COND (<VERB? EXAMINE>
		<COND (,BLACKWOOD-RETURN-SET <TELL "The selector rests at RETURN. You can open " THE ,BLACKWOOD-SERVICE-HATCH ,PERIOD>)
		      (T <TELL "The pointer is at HOLD. The positions around it have worn blank. The ward receipt would tell you where to turn it." CR>)>)
	      (<VERB? TURN TURN-BARE MOVE PUSH>
		<COND (,BLACKWOOD-RETURN-SET <TELL "The selector is already at RETURN." CR>)
		      (<NOT ,BLACKWOOD-RETURN-KNOWN>
			<TELL "It could go either way from HOLD. You stop before moving it. There should be a record of the setting on " THE ,BLACKWOOD-WARD-RECEIPT ,PERIOD>)
		      (T
			<SETG BLACKWOOD-RETURN-SET T>
			<TELL "You turn it one click back from HOLD, as Vale wrote. The pointer settles above the ghost of the word RETURN. The latch in the service hatch lifts." CR>)>)>>

<ROUTINE BLACKWOOD-HATCH-F ()
	<COND (<VERB? EXAMINE>
		<COND (<EQUAL? ,HERE ,CABLE-GALLERY> <TELL "The hatch lies flat in a recess. The service switchroom is west." CR>)
		      (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL "The hatch lies flat in a recess. The cable gallery is east." CR>)
		      (,BLACKWOOD-RETURN-SET <TELL "The latch is up. The hatch will open now." CR>)
		      (T <TELL "A linkage from the return selector holds the hatch shut." CR>)>)
	      (<VERB? OPEN MOVE PUSH>
		<COND (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL CTHE ,BLACKWOOD-SERVICE-HATCH " is already open" ,PERIOD>)
		      (<NOT ,BLACKWOOD-RETURN-SET> <TELL "The hatch will not move. Set the return selector first." CR>)
		      (T
			<FSET ,BLACKWOOD-SERVICE-HATCH ,OPENBIT>
			<TELL "You fold the hatch into its recess. The cable gallery is open to the east." CR>)>)
	      (<VERB? CLOSE>
		<COND (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL "A stop holds the folded hatch in its recess." CR>)
		      (T <TELL "The hatch is already shut." CR>)>)>>

<ROUTINE BLACKWOOD-JUNCTION-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "A warning on the junction label reads: 'Return feeds the chapel by default. For witness playback, pull the monitor lever and turn the reel in the listening room.' Someone has worn the word 'chapel' almost away with a thumbnail." CR>)>>

<ROUTINE BLACKWOOD-MONITOR-F ()
	<COND (<VERB? EXAMINE>
		<COND (,BLACKWOOD-MONITOR-SET <TELL "The lever points to LISTENING ROOM." CR>)
		      (T <TELL "The lever points to CHAPEL. It has a pull grip. The junction label gives the playback procedure." CR>)>)
	      (<VERB? MOVE PUSH TURN TURN-BARE>
		<COND (,BLACKWOOD-MONITOR-SET <TELL "The return is already feeding the listening room." CR>)
		      (T
			<SETG BLACKWOOD-MONITOR-SET T>
			<TELL "The lever settles into its catch. A faint click comes from the listening room to the north." CR>)>)>>

<ROUTINE BLACKWOOD-REEL-F ()
	<COND (<VERB? EXAMINE>
		<TELL "The witness reel is threaded. There is a crank for turning it by hand." CR>)
	      (<VERB? LISTEN TURN TURN-BARE MOVE>
		<COND (<NOT ,BLACKWOOD-MONITOR-SET>
			<TELL "You hear the chapel return, a low and steady hum. The monitor lever in the cable gallery must be set for playback." CR>)
		      (T
			<SETG BLACKWOOD-REEL-HEARD T>
			<TELL "A woman's voice: 'A. Vale, night duty. I asked you to listen for two sets of footsteps. One set meant it was just him. You heard two that night. I was the second.' There is a pause. 'If he takes this reel, look for my witness statement under TWO SETS in the night staff's register.'" CR>)>)>>

<ROUTINE BLACKWOOD-ROSTER-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-VALE-IDENTIFIED T>
		<TELL "Ada Vale had night duty on 1 November. On the following night's roster her name is struck out. No other member of the staff is listed as a witness to a chapel transfer." CR>)>>

<ROUTINE BLACKWOOD-DUTY-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Vale wrote: 'If I disappear from the roster, I still signed the statement. Match my correction on the carbon order against the voice on the reel. The register in the next room has a row for each phrase. I never wrote the phrases here.'" CR>)>>

<ROUTINE BLACKWOOD-TESTIMONY-ROOM-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "You are in the testimony room. The witness register lies open, its outer pages curled from the damp.">
		<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL " An open shutter leads west to the garden.">)
		      (T <TELL " A latched shutter closes off the garden to the west.">)>
		<TELL " The night office is south." CR>)>>

;"The garden is declared in the original dungeon, before the shutter object."
<ROUTINE BLACKWOOD-GARDEN-PASSAGE ()
	<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> ,TESTIMONY-ROOM)
	      (T
		<TELL "The shutter on the east side of the garden opens only from inside." CR>
		<RFALSE>)>>

<ROUTINE BLACKWOOD-REGISTER-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Each row is filed under a witness's phrase. The entries list names and dates but no patient numbers. Vale's duty notebook explains how to identify the right statement." CR>)
	      (<VERB? SEARCH LOOK-INSIDE OPEN>
		<COND (<NOT ,BLACKWOOD-REEL-HEARD>
			<TELL "None of the phrases means anything to you yet. A witness recording might tell you what to look for." CR>)
		      (<NOT ,BLACKWOOD-VALE-IDENTIFIED>
			<TELL "There are two TWO SETS entries. The shift roster in the night office would identify which Vale was on duty." CR>)
		      (<NOT ,BLACKWOOD-ORDER-READ>
			<TELL "You find Vale's name, but the register lists several chapel visits. The carbon order kept in the reading room would give you the date of the one she disputed." CR>)
		      (<FSET? ,BLACKWOOD-WITNESS-STATEMENT ,INVISIBLE>
			<FCLEAR ,BLACKWOOD-WITNESS-STATEMENT ,INVISIBLE>
			<THIS-IS-IT ,BLACKWOOD-WITNESS-STATEMENT>
			<TELL "You find TWO SETS, Ada Vale, 1 November. The slot looks empty until you reach all the way to the back. You draw out a folded witness statement." CR>)
		      (T <TELL "The slot for Vale's statement is empty now." CR>)>)>>

<ROUTINE BLACKWOOD-STATEMENT-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Vale wrote down the patient's words: 'I said I wanted to go home. I heard you come back for me.' Below, in Vale's hand: 'If the patient ever makes it out, let them sign their own name. Let them see this first.' Her signature is still legible." CR>)>>

<ROUTINE BLACKWOOD-SHOW-STATEMENT ()
	<COND (<NOT <EQUAL? ,HERE ,CHAPEL>>
		<TELL "Patient 189 looks past the statement toward the chapel. Try showing it at the altar, where Vale saw the patient." CR>)
	      (,BLACKWOOD-STATEMENT-SHOWN
		<TELL "Patient 189 keeps one finger under the words 'go home'." CR>)
	      (T
		<SETG BLACKWOOD-STATEMENT-SHOWN T>
		<TELL "You show Patient 189 the witness statement. Its finger hovers over the line 'I heard you come back for me.' For the first time, it looks straight at you. 'Two sets,' it says. Then it folds the paper back into your hand." CR>)>>

<ROUTINE BLACKWOOD-SHUTTER-F ()
	<COND (<VERB? EXAMINE>
		<COND (<EQUAL? ,HERE ,OVERGROWN-GARDEN>
			<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "The open shutter leads east into the testimony room." CR>)
			      (T <TELL "The shutter has no latch on the garden side." CR>)>)
		      (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "The shutter is propped open on the garden to the west." CR>)
		      (T <TELL "The bottom edge is low enough to step through once you lift the latch from this side." CR>)>)
	      (<VERB? OPEN MOVE PUSH>
		<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "The garden shutter is already open." CR>)
		      (<EQUAL? ,HERE ,OVERGROWN-GARDEN> <TELL "The shutter opens only from inside." CR>)
		      (T
			<FSET ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT>
			<TELL "You lift the latch and prop the shutter open. You can step west into the garden." CR>)>)
	      (<VERB? CLOSE>
		<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "The crooked frame would be hard to unlatch again. You leave it propped open." CR>)
		      (T <TELL "The shutter is already closed." CR>)>)>>

<ROUTINE BLACKWOOD-INVESTIGATION-HINT ()
	<COND (<NOT ,BLACKWOOD-TRANSFER-READ>
		<SHOW-HINT 13 "The transfer has a trail outside the patient file."
			"The records annex is north of reception."
			"Start with the transfer slip." "READ TRANSFER SLIP">)
	      (<NOT ,BLACKWOOD-ASH-IDENTIFIED>
		<SHOW-HINT 7 "The slip bears a mark that stood in for a name."
			"Follow the transfer record to intake in the annex."
			"Read the ledger with the slip's date in mind." "READ ADMISSION LEDGER">)
	      (<NOT ,BLACKWOOD-RETURN-KNOWN>
		<SHOW-HINT 8 "The ward kept a receipt under an alias."
			"Look in the index room east of intake."
			"Search the cards, then read the receipt." "SEARCH CARD INDEX; READ WARD RECEIPT">)
	      (<NOT ,BLACKWOOD-REEL-HEARD>
		<SHOW-HINT 9 "The receipt tells you how to follow the witness return."
			"Go east from hydrotherapy and north into the service switchroom."
			"Set the return, open the hatch, and route playback to the listening room."
			"TURN RETURN SELECTOR; OPEN SERVICE HATCH; EAST; PULL MONITOR LEVER; NORTH; TURN WITNESS REEL">)
	      (<NOT ,BLACKWOOD-ORDER-READ>
		<SHOW-HINT 10 "Vale said to compare the recording with a disputed order."
			"Go to the reading room north of the operating theater."
			"Lift the blotter and read the carbon underneath." "SEARCH READING BLOTTER; READ CARBON ORDER">)
	      (<NOT ,BLACKWOOD-VALE-IDENTIFIED>
		<SHOW-HINT 11 "The name in the recording was abbreviated."
			"Go to the night office east of the staff quarters."
			"The names for that night are on the roster." "READ SHIFT ROSTER">)
	      (T
		<SHOW-HINT 12 "The witness meant for the patient to see her account."
			"Search the register north of the night office."
			"Take Vale's statement to the altar before giving the dose."
			"SEARCH WITNESS REGISTER; TAKE WITNESS STATEMENT; SHOW WITNESS STATEMENT TO PATIENT">)>>
