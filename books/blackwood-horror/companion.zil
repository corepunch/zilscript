<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,SANITARIUM-GATE>
        <CHOICE "sanitarium.enter" "Enter the sanitarium" "north" ,CHOICE-PROGRESS 100>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "sanitarium.road" "Follow the service road to the ticket lodge" "south" ,CHOICE-INVESTIGATE 78>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "sanitarium.plaque" "Read the loose brass plaque" "read brass plaque" ,CHOICE-INVESTIGATE 75>)
       (<EQUAL? ,HERE ,STAFF-QUARTERS>
        <CHOICE "staff.laundry" "Climb to the laundry porch" "up" ,CHOICE-INVESTIGATE 77>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "staff.cafeteria" "Walk to the cafeteria" "west" ,CHOICE-PROGRESS 85>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "staff.night" "Visit the night office" "east" ,CHOICE-INVESTIGATE 80>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "staff.admin" "Return to administration" "south" ,CHOICE-RETURN 70>
        <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,OBSERVATION-DECK>
        <CHOICE "deck.ladder" "Climb to the examination annex" "up" ,CHOICE-INVESTIGATE 75>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "deck.office" "Enter the administrative wing" "north" ,CHOICE-PROGRESS 90>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "deck.stairs" "Try the stairs back to the theater" "west" ,CHOICE-RETURN 70>
        <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,OVERGROWN-GARDEN>
        <CHOICE "garden.lower" "Follow the steps to the sundial" "down" ,CHOICE-INVESTIGATE 75>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "garden.chapel" "Try the chapel to the north" "north" ,CHOICE-PROGRESS 88>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "garden.shutter" "Try the shutter in the east wall" "east" ,CHOICE-INVESTIGATE 80>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "garden.cafe" "Return to the cafeteria" "south" ,CHOICE-RETURN 70>
        <CHOICE-DETAILS "group" "move">
        <COND (<NOT ,CHAPEL-UNLOCKED>
               <CHOICE "garden.latch" "Test the lock on the chapel door" "open chapel door" ,CHOICE-PROGRESS 98>)>)
       (T <BH-DISTRICT-CHOICES>)>>
