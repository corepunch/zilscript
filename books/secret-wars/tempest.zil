;"Section 5: Call of Galactus / The Tempest (MHSP1, printed p. 8).
  Campaign code calls SW-TEMPEST-SHIFT once per calendar transition.
  That routine settles the outgoing shift before rolling the new one."

<CONSTANT SW-TEMPEST-DAY 2>
<CONSTANT SW-TEMPEST-RAIN-DAMAGE 100>
<CONSTANT SW-TEMPEST-THUNDER-DAMAGE 75>
<CONSTANT SW-TEMPEST-LANDSLIDE-DAMAGE 75>
<CONSTANT SW-TEMPEST-MONSTROUS 75>
<CONSTANT SW-TEMPEST-KARMA 30>
<CONSTANT SW-TEMPEST-CAVE-IN 1>
<CONSTANT SW-TEMPEST-LANDSLIDE 2>

<GLOBAL SW-GALACTUS-CALLING <>>
<GLOBAL SW-TEMPEST-STAMP 0>
<GLOBAL SW-TEMPEST-ACTIVE <>>
<GLOBAL SW-TEMPEST-TRIED <>>
<GLOBAL SW-TEMPEST-CALM-AREA <>>
<GLOBAL SW-TEMPEST-MONITOR-DOWN <>>
<GLOBAL SW-TEMPEST-REPAIR-DUE <>>
<GLOBAL SW-TEMPEST-REPAIR-OK <>>
<GLOBAL SW-TEMPEST-SECTORS <LTABLE HB-DOCK HB-MONITOR>>
<GLOBAL SW-TEMPEST-DAMAGE <TABLE 0 0>>

<SYNTAX REPAIR OBJECT = V-SW-REPAIR>
<ROUTINE V-SW-REPAIR () <TELL "That does not need repair." CR>>

<OBJECT SW-TEMPEST
 (IN LOCAL-GLOBALS) (DESC "Tempest")
 (SYNONYM TEMPEST STORM WIND RAIN THUNDER) (FLAGS NDESCBIT)
 (ACTION SW-TEMPEST-F)>

<ROUTINE SW-TEMPEST-SECTOR (ROOM "AUX" (I 1))
 <REPEAT ()
  <COND (<G? .I <GET ,SW-TEMPEST-SECTORS 0>> <RETURN 0>)
        (<EQUAL? .ROOM <GET ,SW-TEMPEST-SECTORS .I>> <RETURN .I>)>
  <SET I <+ .I 1>>>>

<ROUTINE SW-TEMPEST-RANDOM-SECTOR ()
 <GET ,SW-TEMPEST-SECTORS <ROLL 1 <GET ,SW-TEMPEST-SECTORS 0>>>>

<ROUTINE SW-TEMPEST-DAMAGE-AT (ROOM "AUX" (I <SW-TEMPEST-SECTOR .ROOM>))
 <COND (<0? .I> 0) (T <GET ,SW-TEMPEST-DAMAGE <- .I 1>>)>>

<ROUTINE SW-TEMPEST-MONITOR-OPERABLE? ()
 <AND <NOT ,SW-TEMPEST-MONITOR-DOWN>
      <NOT <EQUAL? <SW-TEMPEST-DAMAGE-AT ,HB-MONITOR> ,SW-TEMPEST-LANDSLIDE>>>>

<ROUTINE SW-TEMPEST-OUTSIDE? (ROOM)
 <EQUAL? .ROOM ,HEROES-PLAIN ,MOUNT-GALACTUS>>

<ROUTINE SW-TEMPEST-LOOK ()
 <COND (<AND ,SW-TEMPEST-ACTIVE <SW-TEMPEST-OUTSIDE? ,HERE>>
        <COND (<EQUAL? ,HERE ,SW-TEMPEST-CALM-AREA>
               <TELL "The Tempest is held back here." CR>)
              (T <TELL "Wind and rain whip across the open ground. Thunder rolls overhead. Unless you can stop the Tempest, find shelter before the shift ends." CR>)>)>
 <RFALSE>>

<ROUTINE SW-CALL-GALACTUS ()
 <COND (,SW-GALACTUS-CALLING <RFALSE>)>
 <SETG SW-GALACTUS-CALLING T>
 <COND (<OR <EQUAL? ,HERE ,MOUNT-GALACTUS>
            <AND <EQUAL? ,HERE ,HB-MONITOR> <SW-TEMPEST-MONITOR-OPERABLE?>>>
        <SW-GALACTUS-CALL-REPORT>)>>

<ROUTINE SW-GALACTUS-CALL-REPORT ()
 <COND (,SW-GALACTUS-CALLING
        <TELL "Galactus has risen from where the Beyonder struck him down. He stands motionless on a high peak." CR>)>>

<ROUTINE SW-TEMPEST-EXPOSURE ("AUX" (OUTSIDE <SW-TEMPEST-OUTSIDE? ,HERE>))
 <COND (<EQUAL? ,HERE ,SW-TEMPEST-CALM-AREA> <RFALSE>)
       (.OUTSIDE
        <LOSE ,HERO ,A-HEALTH ,SW-TEMPEST-RAIN-DAMAGE>
        <LOSE ,HERO ,A-HEALTH ,SW-TEMPEST-THUNDER-DAMAGE>
        <TELL "The unprotected rain and wind inflict Unearthly damage (100 Health)." CR
              "Outside, the thunder inflicts Monstrous damage (75 Health)." CR>)
       (<EQUAL? <SW-TEMPEST-DAMAGE-AT ,HERE> ,SW-TEMPEST-CAVE-IN>
        <LOSE ,HERO ,A-HEALTH ,SW-TEMPEST-RAIN-DAMAGE>
        <TELL "The wind through the breach inflicts Unearthly damage (100 Health)." CR>)>>

<ROUTINE SW-TEMPEST-MARK-DAMAGE (SECTOR KIND "AUX" (I <SW-TEMPEST-SECTOR .SECTOR>))
 <COND (<0? .I> <RFALSE>)
       (<L? <GET ,SW-TEMPEST-DAMAGE <- .I 1>> .KIND>
        <PUT ,SW-TEMPEST-DAMAGE <- .I 1> .KIND>)>>

<ROUTINE SW-TEMPEST-INCIDENT ("AUX" ROLL-N SECTOR GROUP)
 <COND (<G? <ROLL 1 100> 30> <RFALSE>)>
 <SET ROLL-N <ROLL 1 10>>
 <COND (<L? .ROLL-N 4>
        <SETG SW-TEMPEST-MONITOR-DOWN T>
        <COND (<NOT <0? <SW-TEMPEST-SECTOR ,HERE>>>
               <TELL "A lightning strike surges through Herobase. The monitoring equipment goes out." CR>)>)
       (<L? .ROLL-N 7>
        <SET SECTOR <SW-TEMPEST-RANDOM-SECTOR>>
        <SW-TEMPEST-MARK-DAMAGE .SECTOR ,SW-TEMPEST-CAVE-IN>
        <COND (<NOT <0? <SW-TEMPEST-SECTOR ,HERE>>>
               <SET GROUP <SW-TEMPEST-RANDOM-SECTOR>>
               <COND (<NOT <EQUAL? ,HERE .GROUP>> <GOTO .GROUP>)>
               <TELL "Winds collapse part of " D .SECTOR "." CR>
               <COND (<EQUAL? ,HERE .SECTOR>
                      <TELL "The wind reaches you through the breach. Leave this sector before the shift ends." CR>)>)>)
       (T
        <SET SECTOR <SW-TEMPEST-RANDOM-SECTOR>>
        <SW-TEMPEST-MARK-DAMAGE .SECTOR ,SW-TEMPEST-LANDSLIDE>
        <COND (<NOT <0? <SW-TEMPEST-SECTOR ,HERE>>>
               <TELL "Rain and lightning bring down a landslide. " D .SECTOR " is inoperable." CR>)>
        <COND (<EQUAL? ,HERE .SECTOR>
               <LOSE ,HERO ,A-HEALTH ,SW-TEMPEST-LANDSLIDE-DAMAGE>
               <TELL "The slide hits you for Monstrous slugfest damage (75 Health)." CR>)>)>>

<ROUTINE SW-TEMPEST-REPAIR-COMPLETE ()
 <SETG SW-TEMPEST-REPAIR-DUE <>>
 <COND (<AND ,SW-TEMPEST-REPAIR-OK
                <NOT <EQUAL? <SW-TEMPEST-DAMAGE-AT ,HB-MONITOR> ,SW-TEMPEST-LANDSLIDE>>>
        <SETG SW-TEMPEST-MONITOR-DOWN <>>
        <COND (<EQUAL? ,HERE ,HB-MONITOR>
               <TELL "The repair shift ends. The monitoring equipment works again." CR>)>)
       (<EQUAL? ,HERE ,HB-MONITOR>
        <TELL "The repair shift ends, but the monitor is still inoperable." CR>)>>

<ROUTINE SW-TEMPEST-CHECK-HEALTH ()
 <COND (<0? <STAT ,HERO ,A-HEALTH>>
        <TELL "Your hero is unconscious. The solo test stops here." CR>
        <FINISH> <RTRUE>)>>

<ROUTINE SW-TEMPEST-SHIFT (DAY SHIFT "AUX" (STAMP <+ <* .DAY 4> .SHIFT>))
 <COND (<EQUAL? .STAMP ,SW-TEMPEST-STAMP> <RFALSE>)>
 <COND (,SW-TEMPEST-ACTIVE <SW-TEMPEST-EXPOSURE>)>
 <COND (<SW-TEMPEST-CHECK-HEALTH> <RFALSE>)>
 <COND (,SW-TEMPEST-REPAIR-DUE <SW-TEMPEST-REPAIR-COMPLETE>)>
 <SETG SW-TEMPEST-STAMP .STAMP>
 <SETG SW-TEMPEST-ACTIVE <EQUAL? .DAY ,SW-TEMPEST-DAY>>
 <SETG SW-TEMPEST-TRIED <>>
 <SETG SW-TEMPEST-CALM-AREA <>>
 <COND (,SW-TEMPEST-ACTIVE <SW-TEMPEST-INCIDENT> <SW-TEMPEST-CHECK-HEALTH>)>
 <RFALSE>>

<ROUTINE SW-TEMPEST-MONITOR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,SW-MONITOR>> <RFALSE>)
       (<VERB? SW-REPAIR>
        <COND (<EQUAL? <SW-TEMPEST-DAMAGE-AT ,HB-MONITOR> ,SW-TEMPEST-LANDSLIDE>
               <TELL "The landslide put this sector out of operation." CR>)
              (<NOT ,SW-TEMPEST-MONITOR-DOWN>
               <TELL "The monitoring equipment is already operational." CR>)
              (,SW-TEMPEST-REPAIR-DUE
               <TELL "The repair is already using this shift." CR>)
              (T
               <SETG SW-TEMPEST-REPAIR-DUE T>
               <SETG SW-TEMPEST-REPAIR-OK
                 <COND (<NOT <L? <STAT ,HERO ,A-REASON> ,SW-TEMPEST-MONSTROUS>>
                        <TELL "Monstrous Reason is enough; no FEAT roll is needed." CR> T)
                       (T <CHECK ,HERO ,A-REASON 0 1>)>>
               <TELL "The repair takes one shift." CR>)>)
       (<AND <VERB? EXAMINE READ LOOK-INSIDE USE>
             <NOT <SW-TEMPEST-MONITOR-OPERABLE?>>>
        <TELL "The monitoring equipment is inoperable." CR>)>>

<ROUTINE SW-TEMPEST-POWER-TIER ()
 <COND (<EQUAL? ,RPG-PRESET-INDEX 2> 3)
       (<EQUAL? ,RPG-PRESET-INDEX 4> 2)
       (T 0)>>

<ROUTINE SW-TEMPEST-F ("AUX" (TIER <SW-TEMPEST-POWER-TIER>))
 <COND (<NOT <EQUAL? ,PRSO ,SW-TEMPEST>> <RFALSE>)
       (<AND <VERB? EXAMINE LISTEN RPG-POWER> <NOT ,SW-TEMPEST-ACTIVE>>
        <TELL "The Tempest is not raging now." CR>)
       (<VERB? EXAMINE LISTEN>
        <TELL "The Tempest batters Battleplanet. Shelter from the wind, rain, and thunder." CR>)
       (<VERB? RPG-POWER>
        <COND (<0? .TIER>
               <TELL "You cannot control the Tempest. Take shelter." CR>)
              (,SW-TEMPEST-TRIED
               <TELL "You have already attempted to control the Tempest this shift." CR>)
              (T <SETG SW-TEMPEST-TRIED T>
                 <COND (<CHECK ,HERO ,A-POWER 0 .TIER>
                        <SETG SW-TEMPEST-CALM-AREA ,HERE>
                        <GAIN ,HERO ,A-KARMA ,SW-TEMPEST-KARMA>
                        <TELL "The weather settles in this area for the shift. You gain 30 Karma." CR>)
                       (T <TELL "The Tempest continues. Take shelter." CR>)>)>)>>
