;"Startup, status and shared story helpers."

<ROUTINE MD-STRAP-TAUT? () <IN? ,MD-RESCUE-STRAP ,RAILS>>

<ROUTINE MD-DRONE-WATCHING-WALL? ()
 <AND <EQUAL? ,HERE ,RELAY> ,MD-LAMP-AIMED <NOT ,DISABLED>>>

;"What an English reader's world needs besides words: room lists run together
  and the way to each room is a compass word."
<ROUTINE SETUP-ROOM-LISTS () <SETG COMPACT-ROOM-LISTS T>>

<ROUTINE WALK-TO-BRIDGE ()
 <DO-WALK ,P?WEST>>

<ROUTINE WALK-TO-RELAY () <DO-WALK ,P?EAST>>

<ROUTINE MSG-OPENING ()
 <TELL "Your radio crackles. \"The city's dark. Get those passengers out.\"" CR CR>
 <TELL D ,HERE CR>>

<ROUTINE MSG-USE ()
 <TELL "Say what you want to do with " THE ,PRSO "." CR>>

<ROUTINE MSG-LOSS-RELAY ()
 <TELL "The drone's beam pins you to the floor. The rescue crew drags you out into the rain, and behind you the drone keeps its watch over the dark city.">>

<ROUTINE MSG-LOSS-BRIDGE ()
 <TELL "Your grip fails and you fall against the rails. The crew pulls the passengers down without you and carries you off the bridge in their net.">>

<ROUTINE MSG-LOSS-ENDING ()
 <TELL " Meridian will need another hero tonight." CR CR "THE END: CARRIED FROM THE STORM" CR CR>>

<ROUTINE MSG-LEAP-BRIDGE ()
 <TELL "You look down at the river and think better of it. The passengers need you up here." CR>>

<ROUTINE MSG-LEAP-IDLE ()
 <TELL "You bounce on your heels, ready for anything." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "An old steel bridge with tram rails down the middle, running out over the river to the relay station." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "Through the door, the bridge runs west into the rain." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "You are standing on it." CR>>

<ROUTINE SCENE-REACTION ()
 <COND (,PRSI <RFALSE>)
       (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,TRAM> <VERB? KNOCK>>
        <COND (,RESCUED <TELL "You knock once. The empty tram answers like an enormous tin drum." CR>)
              (T <SETG MD-BOY-TAPPED T> <TELL "A child in a yellow coat taps back twice. Then a grown-up puts a steadying hand on his shoulder." CR>)>)
       (<AND <EQUAL? ,PRSO ,SUPPLIES> <VERB? SMELL>>
        <TELL "The case smells like disinfectant and wet concrete. It isn't an improvement on either." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF> <SETUP-ROOM-LISTS>
 <SETG HERE ,BRIDGE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <BRIDGE-F ,M-ENTER>
 <MSG-OPENING> <V-LOOK>
 <MAIN-LOOP> <AGAIN>>
