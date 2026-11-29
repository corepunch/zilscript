<ROUTINE SUGGEST-ACTIONS ()
 <LDG-SIDE-CHOICES>
 <LDG-CONNECTING-ROUTES>
 <LDG-IMPRESSION-CHOICES>
 <COND
  (<EQUAL? ,HERE ,VESTIBULE>
   <CHOICE "vestibule.1" "Read why the hearing was called" "read auction notice" ,CHOICE-INVESTIGATE 99>
   <CHOICE "vestibule.urn" "Look into the coffee urn" "look in coffee urn" ,CHOICE-INVESTIGATE 98>
   <CHOICE "vestibule.2" "Enter the hearing" "north" ,CHOICE-INVESTIGATE 98>
   <CHOICE "vestibule.3" "Find the porter" "east" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,CHAMBER>
   <CHOICE "chamber.1" "Hear the clerk" "examine clerk venn" ,CHOICE-INVESTIGATE 99>
   <CHOICE "chamber.2" "Inspect the evidence panel" "examine evidence panel" ,CHOICE-INVESTIGATE 98>
   <COND (<NOT ,CASE-READY> <CHOICE "chamber.3" "Try to reconstruct the loss" "spin evidence panel" ,CHOICE-INVESTIGATE 97>)>
   <COND (,CASE-READY <CHOICE "chamber.4" "Consider the finding against Ives" "examine ives tab" ,CHOICE-INVESTIGATE 96>)>
   <COND (,CASE-READY <CHOICE "chamber.5" "Consider the finding against Orr" "examine orr tab" ,CHOICE-INVESTIGATE 95>)>
   <COND (,CASE-READY <CHOICE "chamber.6" "Record a finding against Ives" "spin ives tab" ,CHOICE-INVESTIGATE 94>)>
   <COND (,CASE-READY <CHOICE "chamber.7" "Record a finding against Orr" "spin orr tab" ,CHOICE-INVESTIGATE 93>)>
   <CHOICE "chamber.8" "Go to the scale" "west" ,CHOICE-INVESTIGATE 92>
   <CHOICE "chamber.9" "Check the records" "east" ,CHOICE-INVESTIGATE 91>
   <CHOICE "chamber.10" "Get to the registry" "north" ,CHOICE-INVESTIGATE 90>
   <CHOICE "chamber.11" "Return to the vestibule" "south" ,CHOICE-INVESTIGATE 89>)
  (<EQUAL? ,HERE ,CLOAKROOM>
   <CHOICE "cloakroom.1" "Hear how Ives accounted for himself" "examine porter ives" ,CHOICE-INVESTIGATE 99>
   <CHOICE "cloakroom.coat" "Go through the pockets of Ives's coat" "search wet coat" ,CHOICE-INVESTIGATE 98>
   <CHOICE "cloakroom.2" "Go back to the vestibule" "west" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,SCALEHOUSE>
   <CHOICE "scalehouse.1" "Study the scale" "examine weigh scale" ,CHOICE-INVESTIGATE 99>
   <CHOICE "scalehouse.2" "Check the clock" "examine wall clock" ,CHOICE-INVESTIGATE 98>
   <CHOICE "scalehouse.3" "Return to the hearing" "east" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "records.1" "Read the midnight ledger" "read midnight ledger" ,CHOICE-INVESTIGATE 99>
   <CHOICE "records.2" "Check which key was taken" "examine key cabinet" ,CHOICE-INVESTIGATE 98>
   <CHOICE "records.3" "Look at the crate" "north" ,CHOICE-INVESTIGATE 97>
   <CHOICE "records.4" "Return to the hearing" "west" ,CHOICE-INVESTIGATE 96>)
  (<EQUAL? ,HERE ,CAGE>
   <CHOICE "cage.1" "Study the seal" "examine syndicate seal" ,CHOICE-INVESTIGATE 99>
   <CHOICE "cage.2" "Inspect the crate" "examine transit crate" ,CHOICE-INVESTIGATE 98>
   <CHOICE "cage.lid" "Lift the crate's lid" "open transit crate" ,CHOICE-INVESTIGATE 97>
   <CHOICE "cage.3" "Return to the records" "south" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,REGISTRY>
   <CHOICE "registry.1" "Check the signed register" "read shift register" ,CHOICE-INVESTIGATE 99>
   <CHOICE "registry.2" "Hear the assessor" "examine assessor orr" ,CHOICE-INVESTIGATE 98>
   <CHOICE "registry.smell" "Step close enough to catch Orr's scent" "smell assessor orr" ,CHOICE-INVESTIGATE 97>
   <CHOICE "registry.3" "Return to the hearing" "south" ,CHOICE-INVESTIGATE 97>)
 >>

;"Additional choices for open routes and for the objects on them."
<ROUTINE LDG-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,VESTIBULE>
   <CHOICE "ldg.annex.quay" "Explore Ferry Arcade" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,CLOAKROOM>
   <CHOICE "ldg.annex.crew" "Explore Drying Room" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,SCALEHOUSE>
   <CHOICE "ldg.annex.pulse" "Explore Regulator Shop" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "ldg.annex.file" "Explore Filing Lobby" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,CAGE>
   <CHOICE "ldg.annex.pack" "Explore Sample Bench" "north" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,REGISTRY>
   <CHOICE "ldg.annex.bid" "Explore Tally Lobby" "north" ,CHOICE-INVESTIGATE 76>
   <CHOICE "ldg.annex.dawn" "Explore Dispatch Concourse" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,LDG-QUAY-1>
   <CHOICE "ldg.quay.1.examine" "Inspect the folded tariff" "examine folded tariff" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.1.act" "Open the folded tariff" "open folded tariff" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.1.west" "Go west to Cobbled Ramp" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.1.east" "Go east to Auction Vestibule" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-2>
   <CHOICE "ldg.quay.2.examine" "Inspect the dispatch groove" "examine dispatch groove" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.2.act" "Search the dispatch groove" "search dispatch groove" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.2.east" "Go east to Ferry Arcade" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.2.down" "Go down to Steps to Berth Nine" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.2.north" "Go north to Public Crane" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-3>
   <CHOICE "ldg.quay.3.examine" "Inspect the numbered mooring" "examine numbered mooring" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.3.act" "Rub the numbered mooring" "rub numbered mooring" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.3.up" "Go up to Cobbled Ramp" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.3.south" "Go south to Quay Duty Box" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-4>
   <CHOICE "ldg.quay.4.examine" "Inspect the inspection flag" "examine inspection flag" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.4.act" "Pull the inspection flag" "pull inspection flag" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.4.north" "Go north to Steps to Berth Nine" "north" ,CHOICE-RETURN 85>
   <COND (,LDG-QUAY-8-USED
   <CHOICE "ldg.quay.4.west" "Go west to Harbour Exit" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-QUAY-5>
   <CHOICE "ldg.quay.5.examine" "Inspect the crane clutch" "examine crane clutch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.5.act" "Pull the crane clutch" "pull crane clutch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.5.south" "Go south to Cobbled Ramp" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.5.west" "Go west to Seaward Clock Peg" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-6>
   <CHOICE "ldg.quay.6.examine" "Inspect the tide pin" "examine tide pin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.6.act" "Turn the tide pin" "turn tide pin" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.6.east" "Go east to Public Crane" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.6.south" "Go south to Rain Shelter" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-7>
   <CHOICE "ldg.quay.7.examine" "Inspect the oilskin curtain" "examine oilskin curtain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.7.act" "Pull the oilskin curtain" "pull oilskin curtain" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.7.north" "Go north to Seaward Clock Peg" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.7.west" "Go west to Quay Lap" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-8>
   <CHOICE "ldg.quay.8.examine" "Inspect the receipt clip" "examine receipt clip" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.8.act" "Open the receipt clip" "open receipt clip" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.8.east" "Go east to Rain Shelter" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.8.down" "Go down to Harbour Exit" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-9>
   <CHOICE "ldg.quay.9.examine" "Inspect the worn turnplate" "examine worn turnplate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.9.act" "Turn the worn turnplate" "turn worn turnplate" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.9.up" "Go up to Quay Lap" "up" ,CHOICE-RETURN 85>
   <COND (,LDG-QUAY-8-USED
   <CHOICE "ldg.quay.9.east" "Go east to Quay Duty Box" "east" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-CREW-1>
   <CHOICE "ldg.crew.1.examine" "Inspect the darning hoop" "examine darning hoop" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.1.act" "Feel the darning hoop" "touch darning hoop" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.1.east" "Go east to Relief Desk" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.1.west" "Go west to Cloakroom" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-2>
   <CHOICE "ldg.crew.2.examine" "Inspect the wage card" "examine wage card" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.2.act" "Turn the wage card" "turn wage card" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.2.west" "Go west to Drying Room" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.2.down" "Go down to Laundry Steps" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-CREW-8-USED
   <CHOICE "ldg.crew.2.ne" "Go northeast to Return Landing" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-CREW-3>
   <CHOICE "ldg.crew.3.examine" "Inspect the white chalk bar" "examine white chalk bar" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.3.act" "Rub the white chalk bar" "rub white chalk bar" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.3.up" "Go up to Relief Desk" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.3.east" "Go east to Break Room" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-4>
   <CHOICE "ldg.crew.4.examine" "Inspect the accordion shelf" "examine accordion shelf" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.4.act" "Open the accordion shelf" "open accordion shelf" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.4.west" "Go west to Laundry Steps" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.4.north" "Go north to Window by the Bell" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-5>
   <CHOICE "ldg.crew.5.examine" "Inspect the enamel lid" "examine enamel lid" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.5.act" "Open the enamel lid" "open enamel lid" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.5.south" "Go south to Break Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.5.up" "Go up to Porters' Stair" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-6>
   <CHOICE "ldg.crew.6.examine" "Inspect the loose bootplate" "examine loose bootplate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.6.act" "Tap the loose bootplate and listen" "knock on loose bootplate" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.6.down" "Go down to Window by the Bell" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.6.east" "Go east to Piecework Alcove" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-7>
   <CHOICE "ldg.crew.7.examine" "Inspect the overtime wheel" "examine overtime wheel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.7.act" "Turn the overtime wheel" "turn overtime wheel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.7.west" "Go west to Porters' Stair" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.7.south" "Go south to Staff Postroom" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-8>
   <CHOICE "ldg.crew.8.examine" "Inspect the union tube" "examine union tube" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.8.act" "Open the union tube" "open union tube" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.8.north" "Go north to Piecework Alcove" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.8.up" "Go up to Return Landing" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-9>
   <CHOICE "ldg.crew.9.examine" "Inspect the wooden whistle" "examine wooden whistle" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.9.act" "Listen to the wooden whistle" "listen to wooden whistle" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.9.down" "Go down to Staff Postroom" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-CREW-8-USED
   <CHOICE "ldg.crew.9.sw" "Go southwest to Relief Desk" "southwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PULSE-1>
   <CHOICE "ldg.pulse.1.examine" "Inspect the pendulum catch" "examine pendulum catch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.1.act" "Pull the pendulum catch" "pull pendulum catch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.1.west" "Go west to Clock Vise" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.1.east" "Go east to Weigh Room" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-2>
   <CHOICE "ldg.pulse.2.examine" "Inspect the minute socket" "examine minute socket" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.2.act" "Feel the minute socket" "touch minute socket" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.2.east" "Go east to Regulator Shop" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.2.north" "Go north to Governor Steps" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.2.up" "Go up to Tone Pipe" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-3>
   <CHOICE "ldg.pulse.3.examine" "Inspect the amber rotor" "examine amber rotor" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.3.act" "Wind the amber rotor" "wind amber rotor" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.3.south" "Go south to Clock Vise" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.3.west" "Go west to Pulse Bench" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-4>
   <CHOICE "ldg.pulse.4.examine" "Inspect the tone striker" "examine tone striker" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.4.act" "Listen to the tone striker" "listen to tone striker" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.4.down" "Go down to Clock Vise" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-PULSE-7-USED
   <CHOICE "ldg.pulse.4.north" "Go north to Proof Window" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PULSE-5>
   <CHOICE "ldg.pulse.5.examine" "Inspect the printer comb" "examine printer comb" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.5.act" "Push the printer comb" "push printer comb" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.5.east" "Go east to Governor Steps" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.5.down" "Go down to Cable Return" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-6>
   <CHOICE "ldg.pulse.6.examine" "Inspect the moss gasket" "examine moss gasket" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.6.act" "Feel the moss gasket" "touch moss gasket" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.6.up" "Go up to Pulse Bench" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.6.north" "Go north to Recorder's Landing" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-7>
   <CHOICE "ldg.pulse.7.examine" "Inspect the punched tape" "examine punched tape" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.7.act" "Search the punched tape" "search punched tape" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.7.south" "Go south to Cable Return" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.7.west" "Go west to Quiet Dial" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-8>
   <CHOICE "ldg.pulse.8.examine" "Inspect the stop dial" "examine stop dial" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.8.act" "Turn the stop dial" "turn stop dial" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.8.east" "Go east to Recorder's Landing" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.8.up" "Go up to Proof Window" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-9>
   <CHOICE "ldg.pulse.9.examine" "Inspect the calibrated slide" "examine calibrated slide" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.9.act" "Push the calibrated slide" "push calibrated slide" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.9.down" "Go down to Quiet Dial" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-PULSE-7-USED
   <CHOICE "ldg.pulse.9.south" "Go south to Tone Pipe" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-FILE-1>
   <CHOICE "ldg.file.1.examine" "Inspect the lockbox docket" "examine lockbox docket" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.1.act" "Read the lockbox docket" "read lockbox docket" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.1.east" "Go east to Copying Seat" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.1.west" "Go west to Records Room" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-2>
   <CHOICE "ldg.file.2.examine" "Inspect the double carbon" "examine double carbon" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.2.act" "Turn the double carbon" "turn double carbon" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.2.west" "Go west to Filing Lobby" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.2.south" "Go south to Mandate Landing" "south" ,CHOICE-RETURN 85>
   <COND (,LDG-FILE-6-USED
   <CHOICE "ldg.file.2.north" "Go north to Arbitrator's Return" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-FILE-3>
   <CHOICE "ldg.file.3.examine" "Inspect the shutters clause" "examine shutters clause" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.3.act" "Read the shutters clause" "read shutters clause" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.3.north" "Go north to Copying Seat" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.3.east" "Go east to Copper Vent" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-4>
   <CHOICE "ldg.file.4.examine" "Inspect the vent grille" "examine vent grille" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.4.act" "Open the vent grille" "open vent grille" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.4.west" "Go west to Mandate Landing" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.4.up" "Go up to Red Thread Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-5>
   <CHOICE "ldg.file.5.examine" "Inspect the fine red tie" "examine fine red tie" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.5.act" "Pull the fine red tie" "pull fine red tie" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.5.down" "Go down to Copper Vent" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.5.ne" "Go northeast to Binder's Shelf" "northeast" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-6>
   <CHOICE "ldg.file.6.examine" "Inspect the clasp die" "examine clasp die" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.6.act" "Press the clasp die" "press clasp die" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.6.sw" "Go southwest to Red Thread Room" "southwest" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.6.down" "Go down to Window Seat Archive" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-7>
   <CHOICE "ldg.file.7.examine" "Inspect the cabinet tally" "examine cabinet tally" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.7.act" "Rub the cabinet tally" "rub cabinet tally" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.7.up" "Go up to Binder's Shelf" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.7.north" "Go north to Faded Bench" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-8>
   <CHOICE "ldg.file.8.examine" "Inspect the empty name line" "examine empty name line" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.8.act" "Feel the empty name line" "touch empty name line" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.8.south" "Go south to Window Seat Archive" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.8.west" "Go west to Arbitrator's Return" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-9>
   <CHOICE "ldg.file.9.examine" "Inspect the posted addendum" "examine posted addendum" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.9.act" "Read the posted addendum" "read posted addendum" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.9.east" "Go east to Faded Bench" "east" ,CHOICE-RETURN 85>
   <COND (,LDG-FILE-6-USED
   <CHOICE "ldg.file.9.south" "Go south to Copying Seat" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PACK-1>
   <CHOICE "ldg.pack.1.examine" "Inspect the fluted template" "examine fluted template" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.1.act" "Turn the fluted template" "turn fluted template" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.1.north" "Go north to Pin Bath" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.1.south" "Go south to Transit Cage" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-2>
   <CHOICE "ldg.pack.2.examine" "Inspect the orange oilpot" "examine orange oilpot" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.2.act" "Open the orange oilpot" "open orange oilpot" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.2.south" "Go south to Sample Bench" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.2.north" "Go north to Double Form" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-3>
   <CHOICE "ldg.pack.3.examine" "Inspect the wooden backing" "examine wooden backing" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.3.act" "Press the wooden backing" "press wooden backing" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.3.south" "Go south to Pin Bath" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.3.west" "Go west to Wax Sample Room" "west" ,CHOICE-RETURN 85>
   <COND (,LDG-PACK-6-USED
   <CHOICE "ldg.pack.3.ne" "Go northeast to Release Counter" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PACK-4>
   <CHOICE "ldg.pack.4.examine" "Inspect the pressed rosette" "examine pressed rosette" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.4.act" "Feel the pressed rosette" "touch pressed rosette" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.4.east" "Go east to Double Form" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.4.up" "Go up to Packing Loom" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-5>
   <CHOICE "ldg.pack.5.examine" "Inspect the felt stretcher" "examine felt stretcher" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.5.act" "Pull the felt stretcher" "pull felt stretcher" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.5.down" "Go down to Wax Sample Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.5.ne" "Go northeast to Testing Table" "northeast" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-6>
   <CHOICE "ldg.pack.6.examine" "Inspect the trial board" "examine trial board" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.6.act" "Push the trial board" "push trial board" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.6.sw" "Go southwest to Packing Loom" "southwest" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.6.east" "Go east to Sacking Stair" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-7>
   <CHOICE "ldg.pack.7.examine" "Inspect the packing strap" "examine packing strap" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.7.act" "Pull the packing strap" "pull packing strap" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.7.west" "Go west to Testing Table" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.7.up" "Go up to Assay Window" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-8>
   <CHOICE "ldg.pack.8.examine" "Inspect the brass profile" "examine brass profile" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.8.act" "Turn the brass profile" "turn brass profile" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.8.down" "Go down to Sacking Stair" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.8.east" "Go east to Release Counter" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-9>
   <CHOICE "ldg.pack.9.examine" "Inspect the dented practice latch" "examine dented practice latch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.9.act" "Pull the dented practice latch" "pull dented practice latch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.9.west" "Go west to Assay Window" "west" ,CHOICE-RETURN 85>
   <COND (,LDG-PACK-6-USED
   <CHOICE "ldg.pack.9.sw" "Go southwest to Double Form" "southwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-BID-1>
   <CHOICE "ldg.bid.1.examine" "Inspect the copper reservation" "examine copper reservation" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.1.act" "Read the copper reservation" "read copper reservation" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.1.north" "Go north to Side Parlour" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.1.south" "Go south to Public Registry" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-2>
   <CHOICE "ldg.bid.2.examine" "Inspect the blue opera glasses" "examine blue opera glasses" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.2.act" "Open the blue opera glasses" "open blue opera glasses" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.2.south" "Go south to Tally Lobby" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.2.west" "Go west to Registry Overlook" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-3>
   <CHOICE "ldg.bid.3.examine" "Inspect the viewing screen" "examine viewing screen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.3.act" "Pull the viewing screen" "pull viewing screen" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.3.east" "Go east to Side Parlour" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.3.up" "Go up to Auctioneer's Spare Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-4>
   <CHOICE "ldg.bid.4.examine" "Inspect the paper rostrum" "examine paper rostrum" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.4.act" "Unfold the paper rostrum" "unfold paper rostrum" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.4.down" "Go down to Registry Overlook" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.4.north" "Go north to Inspection Landing" "north" ,CHOICE-RETURN 85>
   <COND (,LDG-BID-7-USED
   <CHOICE "ldg.bid.4.sw" "Go southwest to Overlook Return" "southwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-BID-5>
   <CHOICE "ldg.bid.5.examine" "Inspect the blue guarantee" "examine blue guarantee" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.5.act" "Read the blue guarantee" "read blue guarantee" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.5.south" "Go south to Auctioneer's Spare Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.5.west" "Go west to Clerk's Side Room" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-6>
   <CHOICE "ldg.bid.6.examine" "Inspect the calling slate" "examine calling slate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.6.act" "Rub the calling slate" "rub calling slate" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.6.east" "Go east to Inspection Landing" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.6.down" "Go down to Small Contract Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.6.north" "Go north to Parlour Sink" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-7>
   <CHOICE "ldg.bid.7.examine" "Inspect the silver clasp" "examine silver clasp" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.7.act" "Open the silver clasp" "open silver clasp" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.7.up" "Go up to Clerk's Side Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-8>
   <CHOICE "ldg.bid.8.examine" "Inspect the dried brush" "examine dried brush" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.8.act" "Feel the dried brush" "touch dried brush" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.8.south" "Go south to Clerk's Side Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.8.west" "Go west to Overlook Return" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-9>
   <CHOICE "ldg.bid.9.examine" "Inspect the muted schedule" "examine muted schedule" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.9.act" "Read the muted schedule" "read muted schedule" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.9.east" "Go east to Parlour Sink" "east" ,CHOICE-RETURN 85>
   <COND (,LDG-BID-7-USED
   <CHOICE "ldg.bid.9.ne" "Go northeast to Auctioneer's Spare Room" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-DAWN-1>
   <CHOICE "ldg.dawn.1.examine" "Inspect the morning bell rope" "examine morning bell rope" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.1.act" "Pull the morning bell rope" "pull morning bell rope" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.1.east" "Go east to Sorting Table" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.1.west" "Go west to Public Registry" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-2>
   <CHOICE "ldg.dawn.2.examine" "Inspect the divided tray" "examine divided tray" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.2.act" "Search the divided tray" "search divided tray" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.2.west" "Go west to Dispatch Concourse" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.2.south" "Go south to Sack Room" "south" ,CHOICE-RETURN 85>
   <COND (,LDG-DAWN-8-USED
   <CHOICE "ldg.dawn.2.ne" "Go northeast to Departure Arch" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-DAWN-3>
   <CHOICE "ldg.dawn.3.examine" "Inspect the carrier band" "examine carrier band" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.3.act" "Read the carrier band" "read carrier band" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.3.north" "Go north to Sorting Table" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.3.up" "Go up to Floodlit Stair" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-4>
   <CHOICE "ldg.dawn.4.examine" "Inspect the hooded lantern" "examine hooded lantern" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.4.act" "Open the hooded lantern" "open hooded lantern" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.4.down" "Go down to Sack Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.4.east" "Go east to Landing of Empty Hooks" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-5>
   <CHOICE "ldg.dawn.5.examine" "Inspect the absent dispatch tag" "examine absent dispatch tag" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.5.act" "Rub the absent dispatch tag" "rub absent dispatch tag" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.5.west" "Go west to Floodlit Stair" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.5.south" "Go south to Forward Registers" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-6>
   <CHOICE "ldg.dawn.6.examine" "Inspect the plain receipt book" "examine plain receipt book" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.6.act" "Read the plain receipt book" "read plain receipt book" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.6.north" "Go north to Landing of Empty Hooks" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.6.up" "Go up to Witness Rail" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-7>
   <CHOICE "ldg.dawn.7.examine" "Inspect the tallow marker" "examine tallow marker" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.7.act" "Feel the tallow marker" "touch tallow marker" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.7.down" "Go down to Forward Registers" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.7.west" "Go west to Holding Turn" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-8>
   <CHOICE "ldg.dawn.8.examine" "Inspect the double catch" "examine double catch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.8.act" "Pull the double catch" "pull double catch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.8.east" "Go east to Witness Rail" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.8.north" "Go north to Departure Arch" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-9>
   <CHOICE "ldg.dawn.9.examine" "Inspect the dawn shutter" "examine dawn shutter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.9.act" "Open the dawn shutter" "open dawn shutter" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.9.south" "Go south to Holding Turn" "south" ,CHOICE-RETURN 85>
   <COND (,LDG-DAWN-8-USED
   <CHOICE "ldg.dawn.9.sw" "Go southwest to Sorting Table" "southwest" ,CHOICE-RETURN 85> )>)
 >>

<ROUTINE LDG-IMPRESSION-CHOICES ()
 <COND
  (<AND <IN? ,LDG-PULSE-IMPRESSION ,HERE> <NOT <FSET? ,LDG-PULSE-IMPRESSION ,INVISIBLE>>>
   <CHOICE "ledger.impression.take" "Take the loose pulse impression" "take pulse impression" ,CHOICE-INVESTIGATE 94>)
  (<AND <EQUAL? ,HERE ,SCALEHOUSE> <HELD? ,LDG-PULSE-IMPRESSION> <NOT ,LDG-IMPRESSION-MATCHED>>
   <CHOICE "ledger.impression.compare" "Match the marks against the printer" "compare pulse impression with weigh scale" ,CHOICE-INVESTIGATE 96>)
  (<AND <IN? ,MVENN ,HERE> <HELD? ,LDG-PULSE-IMPRESSION> ,LDG-IMPRESSION-MATCHED <NOT ,LDG-IMPRESSION-FILED>>
   <CHOICE "ledger.impression.file" "Show Venn the authenticated impression" "give pulse impression to clerk venn" ,CHOICE-INTERACT 95>)>>

<ROUTINE LDG-CONNECTING-ROUTES ()
 <COND  (<AND <EQUAL? ,HERE ,LDG-DAWN-9> ,LDG-DAWN-8-USED>
   <CHOICE "ldg-dawn-9.through" "Take the southeast passage to Release Counter" "southeast" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-PACK-9> ,LDG-DAWN-8-USED>
   <CHOICE "ldg-pack-9.through" "Take the northwest passage to Departure Arch" "northwest" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-FILE-9> ,LDG-FILE-6-USED>
   <CHOICE "ldg-file-9.through" "Take the northeast passage to Staff Postroom" "northeast" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-CREW-8> ,LDG-FILE-6-USED>
   <CHOICE "ldg-crew-8.through" "Take the southwest passage to Arbitrator’s Return" "southwest" ,CHOICE-RETURN 84>)
>>
