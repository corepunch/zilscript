;"Only named places from sections 3 and 4. The compass links are a
  reduced parser navigation layer, not a recreation of the foldout map."
<ROOM SW-SETUP (IN ROOMS) (DESC "Secret Wars") (FLAGS RLANDBIT ONBIT)
 (LDESC "Choose Spider-Man, Storm, Iron Man or Thor.")>
<OBJECT SW-CARD-SPIDER (IN SW-SETUP) (DESC "Spider-Man")
 (SYNONYM SPIDER-MAN SPIDERMAN SPIDER) (FLAGS NDESCBIT) (ACTION SW-PRESET-F)>
<OBJECT SW-CARD-STORM (IN SW-SETUP) (DESC "Storm")
 (SYNONYM STORM) (FLAGS NDESCBIT) (ACTION SW-PRESET-F)>
<OBJECT SW-CARD-IRON (IN SW-SETUP) (DESC "Iron Man")
 (SYNONYM IRONMAN MAN) (ADJECTIVE IRON) (FLAGS NDESCBIT) (ACTION SW-PRESET-F)>
<OBJECT SW-CARD-THOR (IN SW-SETUP) (DESC "Thor")
 (SYNONYM THOR) (FLAGS NDESCBIT) (ACTION SW-PRESET-F)>

<ROOM HEROES-PLAIN (IN ROOMS) (DESC "The Heroes' Plain") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MOUNT-GALACTUS)
 (WEST TO HB-DOCK)
 (GLOBAL SW-TEMPEST)
 (ACTION SW-PLAIN-LOOK)>
<OBJECT SW-MAGNETO (IN HEROES-PLAIN) (DESC "Magneto")
 (SYNONYM MAGNETO) (FLAGS NDESCBIT ACTORBIT) (ACTION SW-MAGNETO-F)>
<ROOM MOUNT-GALACTUS (IN ROOMS) (DESC "Mount Galactus") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO HEROES-PLAIN)
 (GLOBAL SW-TEMPEST)
 (ACTION SW-MOUNTAIN-LOOK)>
<ROOM HB-DOCK (IN ROOMS) (DESC "Herobase Vehicle Dock") (FLAGS RLANDBIT ONBIT)
 (EAST TO HEROES-PLAIN)
 (WEST TO HB-MONITOR)
 (LDESC "Herobase's vehicle dock (sector V). The Heroes' Plain lies east; the Monitor Room is west.")>
<ROOM HB-MONITOR (IN ROOMS) (DESC "Herobase Monitor Room") (FLAGS RLANDBIT ONBIT)
 (EAST TO HB-DOCK)
 (LDESC "Herobase's Monitor Room (sector A). The screens can survey outdoor areas of Battleplanet. The vehicle dock is east.")>
<OBJECT SW-MONITOR (IN HB-MONITOR) (DESC "monitor")
 (SYNONYM MONITOR SCREEN SCREENS) (FLAGS NDESCBIT) (ACTION SW-MONITOR-F)>

<ROUTINE SW-PLAIN-LOOK (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Low hills and bands of layered rock cross the Heroes' Plain. Herobase lies west; Mount Galactus lies north." CR>
        <COND (<IN? ,SW-MAGNETO ,HERE> <TELL "Magneto is among the heroes here." CR>)>
        <SW-TEMPEST-LOOK> <RTRUE>)>>
<ROUTINE SW-MOUNTAIN-LOOK (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Mount Galactus rises above the Rolling Hills. The Heroes' Plain lies south." CR>
        <SW-GALACTUS-CALL-REPORT>
        <SW-TEMPEST-LOOK> <RTRUE>)>>
<ROUTINE SW-MONITOR-F ()
 <COND (<SW-TEMPEST-MONITOR-F> <RTRUE>)
       (<AND <EQUAL? ,PRSO ,SW-MONITOR> <VERB? EXAMINE READ>>
        <COND (<NOT <SW-GALACTUS-CALL-REPORT>>
               <TELL "The monitor can survey other areas of the Battleplanet." CR>)>
        <RTRUE>)>>

<ROUTINE SW-NAVIGATION-CHOICES ()
 <COND (<EQUAL? ,HERE ,HEROES-PLAIN>
        <CHOICE "sw.nav.mount" "North to Mount Galactus" "n" ,CHOICE-RETURN 70>
        <CHOICE "sw.nav.dock" "West to the vehicle dock" "w" ,CHOICE-RETURN 70>)
       (<EQUAL? ,HERE ,MOUNT-GALACTUS>
        <CHOICE "sw.nav.plain-s" "South to the Heroes' Plain" "s" ,CHOICE-RETURN 70>)
       (<EQUAL? ,HERE ,HB-DOCK>
        <CHOICE "sw.nav.plain-e" "East to the Heroes' Plain" "e" ,CHOICE-RETURN 70>
        <CHOICE "sw.nav.monitor" "West to the Monitor Room" "w" ,CHOICE-RETURN 70>)
       (<EQUAL? ,HERE ,HB-MONITOR>
        <CHOICE "sw.nav.dock-e" "East to the vehicle dock" "e" ,CHOICE-RETURN 70>)>>
