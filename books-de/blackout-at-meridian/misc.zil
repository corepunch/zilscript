;"Spielstart, Status und gemeinsame Hilfsfunktionen."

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
 <TELL "Dein Funk knistert. »Die Stadt liegt im Dunkeln. Hol die Passagiere raus.«" CR CR>
 <TELL D ,HERE CR>>

<ROUTINE MSG-USE ()
 <TELL "Sag, was du mit " THE ,PRSO " tun möchtest." CR>>

<ROUTINE MSG-LOSS-RELAY ()
 <TELL "Der Drohnenstrahl drückt dich zu Boden. Das Rettungsteam zieht dich in den Regen hinaus, und hinter dir hält die Drohne weiterhin Wacht über die dunkle Stadt.">>

<ROUTINE MSG-LOSS-BRIDGE ()
 <TELL "Dein Griff versagt und du fällst gegen die Schienen. Das Team zieht die Passagiere ohne dich herunter und trägt dich in ihrem Netz von der Brücke.">>

<ROUTINE MSG-LOSS-ENDING ()
 <TELL " Meridian wird heute Nacht einen anderen Helden brauchen." CR CR "DAS ENDE: AUS DEM STURM GETRAGEN" CR CR>>

<ROUTINE MSG-LEAP-BRIDGE ()
 <TELL "Du schaust auf den Fluss hinunter und verwirfst den Gedanken. Die Passagiere brauchen dich hier oben." CR>>

<ROUTINE MSG-LEAP-IDLE ()
 <TELL "Du wippst auf den Absätzen, bereit für alles." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "Eine alte Stahlbrücke mit Straßenbahnschienen in der Mitte, die über den Fluss zur Relaisstation führen." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "Durch die Tür führt die Brücke westwärts in den Regen." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "Du stehst gerade darauf." CR>>

<ROUTINE SCENE-REACTION ()
 <COND (,PRSI <RFALSE>)
       (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,TRAM> <VERB? KNOCK>>
        <COND (,RESCUED <TELL "Du klopfst einmal. Die leere Straßenbahn antwortet wie eine riesige Blechtrommel." CR>)
              (T <SETG MD-BOY-TAPPED T> <TELL "Ein Kind im gelben Mantel klopft zweimal zurück. Dann legt ein Erwachsener eine beruhigende Hand auf seine Schulter." CR>)>)
       (<AND <EQUAL? ,PRSO ,SUPPLIES> <VERB? SMELL>>
        <TELL "Das Behältnis riecht nach Desinfektionsmittel und nassem Beton. Das ist keine Verbesserung gegenüber beiden." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF> <SETUP-ROOM-LISTS>
 <SETG HERE ,BRIDGE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <BRIDGE-F ,M-ENTER>
 <MSG-OPENING> <V-LOOK>
 <MAIN-LOOP> <AGAIN>>
