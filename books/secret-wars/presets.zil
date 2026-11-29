;"Fighting / Agility / Strength / Endurance / Reason / Intuition / Psyche /
  representative power. MHSP1 Roster Booklet and New York, New York p.13; Storm uses the Battleplanet
  weather modifier in the Campaign Book's Heroes' Notes."
<GLOBAL SW-SPIDER-RANKS <LTABLE 30 50 40 40 20 50 40 75>>
<GLOBAL SW-STORM-RANKS <LTABLE 20 30 6 50 6 20 10 75>>
<GLOBAL SW-IRON-RANKS <LTABLE 20 20 40 75 10 20 6 50>>
<GLOBAL SW-THOR-RANKS <LTABLE 100 20 100 100 6 20 50 100>>
<SETG RPG-PRESETS <LTABLE <TABLE "spider-man" SW-SPIDER-RANKS>
                         <TABLE "storm" SW-STORM-RANKS>
                         <TABLE "iron-man" SW-IRON-RANKS>
                         <TABLE "thor" SW-THOR-RANKS>>>
<ROUTINE RPG-PRESET-TITLE (INDEX)
 <COND (<EQUAL? .INDEX 1> <TELL "Spider-Man">)
       (<EQUAL? .INDEX 2> <TELL "Storm">)
       (<EQUAL? .INDEX 3> <TELL "Iron Man">)
       (T <TELL "Thor">)>>
<ROUTINE RPG-PRESET-SUMMARY (INDEX)
 <COND (<EQUAL? .INDEX 1> <TELL "Peter Parker.">)
       (<EQUAL? .INDEX 2> <TELL "Ororo Munroe.">)
       (<EQUAL? .INDEX 3> <TELL "James Rhodes, in armor.">)
       (T <TELL "Prince of Asgard.">)>>
<ROUTINE SW-PRESET-F ("AUX" INDEX)
 <SET INDEX <COND (<EQUAL? ,PRSO ,SW-CARD-SPIDER> 1)
                  (<EQUAL? ,PRSO ,SW-CARD-STORM> 2)
                  (<EQUAL? ,PRSO ,SW-CARD-IRON> 3)
                  (<EQUAL? ,PRSO ,SW-CARD-THOR> 4)>>
 <COND (<NOT .INDEX> <RFALSE>)
       (<VERB? EXAMINE READ>
        <RPG-PRESET-TITLE .INDEX> <CRLF> <RPG-PRESET-SUMMARY .INDEX> <CRLF> <RTRUE>)
       (<VERB? RPG-CHOOSE>
        <RPG-SELECT-PRESET .INDEX> <RPG-BEGIN ,SW-BEGIN> <RTRUE>)>>
