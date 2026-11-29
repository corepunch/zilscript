;"Constants, initial tables and story state."

<CONSTANT MAX-OFFSET 16>

;"A resource with this maximum has no ceiling and is shown without one."
<CONSTANT NO-LIMIT 9999>

;"Live character data. The protagonist starts with fixed ranks."
<GLOBAL HERO <ITABLE 32 0>>

<GLOBAL LAST-ROLL 0>

<GLOBAL LAST-TIER 0>

;"Seven rank attributes and power, health from the physical ranks,
  and karma from the mental ones."
<CONSTANT A-FIGHTING 1>

<CONSTANT A-AGILITY 2>

<CONSTANT A-STRENGTH 3>

<CONSTANT A-ENDURANCE 4>

<CONSTANT A-REASON 5>

<CONSTANT A-INTUITION 6>

<CONSTANT A-PSYCHE 7>

<CONSTANT A-POWER 8>

<CONSTANT A-HEALTH 9>

<CONSTANT A-KARMA 10>

<GLOBAL STATUS-LAYOUT <LTABLE A-HEALTH A-KARMA>>

;"Minimum and nominal rank, then cumulative green, yellow and red
  thresholds. The mortal rank ranges and odds come from the Advanced
  Players' Book; the cosmic entries are explicit, unshiftable bands.
  Rows are ordered from Shift 0 to Beyond. The original chart is not an
  asset of this project."
<CONSTANT FASERIP-ROW-SIZE 5>

<CONSTANT FASERIP-LAST-SHIFTABLE 13>

<CONSTANT FASERIP-LAST-COLUMN 17>

<CONSTANT FASERIP-BEYOND 10000>

<GLOBAL FASERIP-RANKS <TABLE
  0       0     66  95 100
  1       2     61  91 100
  3       4     56  86 100
  5       6     51  81  98
  8      10     46  76  98
  16     20     41  71  95
  26     30     36  66  95
  37     40     31  61  91
  46     50     26  56  91
  63     75     21  51  86
  88    100     16  46  86
  126   150     11  41  81
  176   200      7  41  81
  351   500      4  36  76
  1000 1000      2  36  76
  3000 3000      2  31  71
  5000 5000      2  26  66
  FASERIP-BEYOND FASERIP-BEYOND 2 21 61>>

<GLOBAL LAST-FEAT-RAW 0>

<GLOBAL LAST-FEAT-KARMA 0>

<GLOBAL LAST-FEAT-REQUIRED 0>

<GLOBAL LAST-FEAT-RANK 0>

<GLOBAL HERO-RANKS <LTABLE 20 40 10 20 20 20 10 40>>

<GLOBAL RESCUED <>>

<GLOBAL DISABLED <>>

<GLOBAL BOOSTED <>>

<GLOBAL MD-LAMP-AIMED <>>

<GLOBAL MD-BRIDGE-CALL 0>

<CONSTANT TRAM-INTENSITY 20>

<CONSTANT CONSOLE-INTENSITY 20>

<GLOBAL DRONE-STATS <ITABLE 32 0>>

<GLOBAL MD-RELAY <>>

<GLOBAL MD-GAUGE <>>

<GLOBAL MD-PLATFORM <>>

<GLOBAL MD-LINE <>>

<GLOBAL MD-FERRY <>>

<GLOBAL MD-CREW <>>

<GLOBAL MD-MANIFEST-READ <>>

<GLOBAL MD-RAMP <>>

<GLOBAL MD-RAIL <>>

<GLOBAL MD-WARD-CARD-READ <>>

<GLOBAL MD-TROLLEY <>>

<GLOBAL MD-CLINIC <>>

<GLOBAL MD-WARD-CALL <>>

<GLOBAL MD-CLINIC-REPORT <>>

<GLOBAL MD-LOAD <>>

<GLOBAL MD-CART <>>

<GLOBAL MD-AWNING <>>

<GLOBAL MD-BENCH <>>

<GLOBAL MD-MARKET <>>

<GLOBAL MD-MARKET-REPORT <>>

<GLOBAL MD-ROOFS <>>

<GLOBAL MD-LEDGER <>>

<GLOBAL MD-LINK <>>

<GLOBAL MD-BUFFER <>>

<GLOBAL MD-HORN <>>

<GLOBAL MD-TRANSFER <>>

<GLOBAL MD-LATCH <>>

<GLOBAL MD-CLEAR <>>

<GLOBAL MD-X-RIVER-OPEN <>>

<GLOBAL MD-X-RIVER-READY <>>

<GLOBAL MD-X-CLINIC-OPEN <>>

<GLOBAL MD-X-CLINIC-READY <>>

<GLOBAL MD-X-MARKET-OPEN <>>

<GLOBAL MD-X-MARKET-READY <>>

<GLOBAL MD-X-CIVIC-OPEN <>>

<GLOBAL MD-X-CIVIC-READY <>>

<GLOBAL MD-X-HEIGHTS-OPEN <>>

<GLOBAL MD-X-HEIGHTS-READY <>>
