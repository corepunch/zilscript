;"People, their conversation and other actions."

<OBJECT CREW (IN BRIDGE) (FLAGS NDESCBIT ACTORBIT) (ACTION CREW-F)
 (DESC "rescue crew")
 (SYNONYM CREW RESCUERS NET CHIEF)
 (ADJECTIVE RESCUE)>

<OBJECT MD-DECKHAND (IN MD-FERRY-LANDING) (DESC "deckhand")
 (SYNONYM DECKHAND INEZ PASSENGER) (ADJECTIVE STRANDED FERRY)
 (FLAGS NDESCBIT) (ACTION MD-DECKHAND-F)>

<OBJECT MD-PATIENTS (IN MD-CLINIC-WARD) (DESC "clinic patients")
 (SYNONYM PATIENT PATIENTS PEOPLE) (ADJECTIVE CLINIC WARD)
 (FLAGS NDESCBIT) (ACTION MD-PATIENTS-F)>

<OBJECT MD-STALLHOLDERS (IN MD-MARKET-HALL) (DESC "stallholders")
 (SYNONYM STALLHOLDERS VENDORS PEOPLE) (ADJECTIVE MARKET)
 (FLAGS NDESCBIT) (ACTION MD-STALLHOLDERS-F)>

<ROUTINE CREW-F ()
 <COND (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CREW-EXAMINE-RESCUED>)
              (T <MSG-CREW-EXAMINE>)>)
       (<VERB? TELL HELLO ANSWER YELL>
        <COND (<AND <VERB? TELL> ,PRSI> <MSG-CREW-TOPIC ,PRSI>)
              (,RESCUED <MSG-CREW-TELL-RESCUED>)
              (T <MSG-CREW-TELL>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
       (<VERB? RPG-ATTACK> <MSG-CREW-ATTACK>)
       (<VERB? LISTEN>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-CREW-LISTEN>)>)>>

<ROUTINE MD-DECKHAND-F ()
 <COND (<AND <VERB? RPG-RESCUE PULL MOVE> <EQUAL? ,PRSO ,MD-DECKHAND>>
        <COND (,MD-FERRY <TELL "Inez is already ashore. Her crew can answer one of the signals in the cabin." CR>)
              (<NOT ,MD-PLATFORM> <TELL "The boat is still below the landing. Raise the platform with the yard wheel first." CR>)
              (<NOT ,MD-LINE> <TELL "The ferry slips out of reach. Secure its line with the hook from the pump store first." CR>)
              (T <SETG MD-FERRY T>
                 <MOVE ,MD-DECKHAND ,MD-QUAY>
                 <TELL "You bring the deckhand over the last strip of moving water. 'Inez,' she says as she climbs. 'My crew can get one district moving. Signal from the cabin. I'll check in at the quay shelter first.'" CR>)>)
       (<VERB? EXAMINE TELL TALK LISTEN>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,MD-CREW 1> <TELL "Inez is on the clinic call. Use the bay intercom to coordinate with her crew." CR>)
              (<EQUAL? ,MD-CREW 2>
               <COND (,MD-CART <TELL "Inez's crew has opened the stock passage. Tomas is waiting for you in the market hall." CR>)
                     (T <TELL "Inez's crew has the cart braced. Pull its brake when you've checked " THE ,MD-LOAD-BOARD ,PERIOD>)>)
              (,MD-FERRY <TELL "Inez is safe. Her crew can take one call from the signal cabin." CR>)
              (,MD-LINE <TELL "'The line's holding,' the deckhand says. 'Can you help me onto the landing?' Try RESCUE DECKHAND." CR>)
              (T <TELL "The deckhand keeps one foot braced against the ferry rail. The boat slides out each time she reaches for the landing." CR>)>)>>

<ROUTINE MD-PATIENTS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CLINIC <TELL "Mara is taking names upstairs. Everyone made it out of the ward." CR>)
              (T <TELL "Mara keeps a hand on the trolley. She needs a clear way upstairs and the names from " THE ,MD-MANIFEST ,PERIOD>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-CLINIC <TELL "The patients are already safe." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Mara won't leave anyone behind. Read Inez's manifest at the quay shelter." CR>)
              (<NOT ,MD-WARD-CARD-READ> <TELL "Check the ward card in the switch hall. Mara marked the evacuation procedure there." CR>)
              (<NOT ,MD-TROLLEY> <TELL "The trolley could skid. Set its catch before moving anybody." CR>)
              (T <SETG MD-CLINIC T>
                 <TELL "Mara calls each name as you help the patients upstairs. At the last landing a boy asks if he can be in charge of the blankets. Mara gives him two and goes back for more. The cabinet in the linen store can now spare its insulated link." CR>)>)>>

<ROUTINE MD-STALLHOLDERS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-MARKET <TELL "Tomas has walked the stallholders upstairs and gone back to count empty stalls." CR>)
              (T <TELL "Tomas takes the names of people waiting above the water. He needs a way down and a clear route out." CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-MARKET <TELL "The stallholders are upstairs and dry." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Tomas wants to check his names against Inez's manifest at the quay shelter." CR>)
              (<NOT ,MD-AWNING> <TELL "Pull the awning strap back in the stock passage first. The gusts keep closing the way out." CR>)
              (<NOT ,MD-BENCH> <TELL "Push the rescue bench into reach so the stallholders have a step down." CR>)
              (T <SETG MD-MARKET T>
                 <TELL "You steady the bench while Tomas calls the first name. People come down in pairs. A baker comes last with a paper bag held over her head. 'Tomorrow's starter,' she says. 'We can feed people with that.' The cold store can spare its buffer cell now." CR>)>)>>

<ROUTINE MSG-CREW-EXAMINE-RESCUED ()
 <TELL "The crew is wrapping the passengers in foil blankets on the riverbank. The chief gives you a thumbs-up." CR>>

<ROUTINE MSG-CREW-EXAMINE ()
 <TELL "Firefighters in yellow coats stand below the bridge with a net, shouting up to you through the rain." CR>>

<ROUTINE MSG-CREW-TELL-RESCUED ()
 <COND (,MD-RELAY
        <TELL "\"Hear that?\" The chief stops halfway through folding the net. For a breath there's only rain. \"No rotors. My lot can use the river stairs now.\"" CR>)
       (T
        <TELL "\"Everybody's out,\" the chief calls, squeezing river water from a glove. \"That drone came from the relay station. Go and shut it down. I'll count them again.\"" CR>)>>

<ROUTINE MSG-CREW-TELL ()
 <TELL "\"We've got the net,\" the chief calls. She takes a wrap of wet rope around her wrist. \"That cable won't hold for long. Get the people out; leave the tram to the river.\"" CR>>

<ROUTINE MSG-CREW-TOPIC (TOPIC)
 <COND (<EQUAL? .TOPIC ,TRAM>
        <COND (,RESCUED
               <TELL "\"Leave the tram where it is.\" The chief keeps a corner of the blanket over a boy's boots. \"If he looks up, I want him to see you, not that thing swinging again.\"" CR>)
              (T <MSG-CREW-TELL>)>)
       (<EQUAL? .TOPIC ,CABLE ,RAILS ,MD-RESCUE-STRAP>
        <COND (,RESCUED
               <TELL "The chief tests the net line, then eases it off her wrist. \"Nobody on the cable now. We can let go one hand at a time.\"" CR>)
              (<MD-STRAP-TAUT?>
               <TELL "\"That's held it,\" the chief calls as the net comes up square. \"Keep the strap there. Pass them down one at a time.\"" CR>)
              (T <TELL "\"Don't pull on the cable,\" the chief says. She points past it, to the nearest rail. \"Clip the orange strap to that. The tram needs to stop swinging before little feet can find the step.\"" CR>)>)
       (<EQUAL? .TOPIC ,STATION ,STATION-DOOR>
        <COND (,MD-RELAY <MSG-CREW-TELL-RESCUED>)
              (,RESCUED
               <TELL "\"I saw the drone come out east,\" the chief says, shaking out a second blanket. \"They can wait here with me. You take the door while it's open.\"" CR>)
              (T <TELL "The chief keeps her hands on the net. \"Ask me about the station when I've got dry feet to count.\"" CR>)>)
       (T <TELL "The chief looks up, but doesn't loosen her grip. \"Ask me about the tram, the cable or the relay station. I haven't looked anywhere else tonight.\"" CR>)>>

<ROUTINE MSG-CREW-ATTACK ()
 <TELL "They are on your side." CR>>

<ROUTINE MSG-CREW-LISTEN ()
 <COND (,RESCUED
        <TELL "The chief calls the roll from below. One voice is so small she waits for it twice before reading the next name." CR>)
       (T <TELL "Radios crackle and somebody counts down the strands left on the cable." CR>)>>

<OBJECT MD-JUDE (IN MD-SORTING-LOFT) (DESC "Jude")
 (SYNONYM JUDE CLERK SORTER) (ADJECTIVE COAT LAUNDRY)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION MD-JUDE-F)>

<ROUTINE MD-JUDE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Jude has a pencil behind each ear and nowhere to dry his sleeves. He is looking over the coat hooks, as if counting the gaps." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-COAT-CLAIM>
               <COND (,MD-CLAIM-DRY
                      <TELL "Jude presses his pencil down until the point breaks. “Red button. I know whose that is. Leave the ticket on the return clips; someone should get to say the coat is theirs.”" CR>)
                     (T <TELL "Jude catches the soggy corner before it tears. “Not over the kettle. There's dry heat under the drip rug. Give the paper time before you pick it up again.”" CR>)>)
              (<EQUAL? ,PRSI ,MD-SORTING-HOOKS>
               <TELL "Jude runs his finger along the empty hooks. “The tags count coats going in. The claims tell me who came back for them.”" CR>)
              (T
               <TELL "Jude pulls his sleeve out from under a hanger. “Try the hooks, or the wet claim on the bridge. I'll keep the empty hook for them.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-SALMA (IN MD-INSPECTION-CRADLE) (DESC "Salma")
 (SYNONYM SALMA OPERATOR) (ADJECTIVE HOIST CRADLE)
 (FLAGS ACTORBIT NDESCBIT ARTICLEBIT) (ACTION MD-SALMA-F)>

<ROUTINE MD-SALMA-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A grease line runs from Salma's little finger to the seam of her sleeve. She has been counting which parts of the cradle she can hold without reaching outside." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-CAGE-KEEPER ,MD-CHALK-TUBE>
               <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
                      <TELL "Salma flicks the pin with one finger. “Now the beam can knock. It can't take the chalk with it.”" CR>)
                     (T <TELL "Salma holds up two fingers, as far apart as the pinholes. “We keep a retaining pin in the locker. Without it, anything in that cup will make the trip without us.”" CR>)>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "“Wait till you're level,” Salma says. She keeps her eyes on the uprights, not on you." CR>)
              (T <TELL "Salma tries a flake of chalk against her thumbnail; it powders white. “I need a fresh mark on the upper beam, not a guess made in the dark.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>
