;"Shelter route: room topology and parser vocabulary."

<ROOM MD-X-COVERED-CUT (IN ROOMS)
 (DESC "Covered Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old road runs under the footway. A wall chart keeps it from looking abandoned, though the drip can beneath it does its best in the other direction. Paths lead east to Notice Vault; north to Listening Post; up to the footway.")
 (EAST TO MD-X-NOTICE-VAULT)
 (NORTH TO MD-X-LISTENING-POST)
 (UP TO MD-FOOTWAY)>

<OBJECT MD-X-WALLCHART (IN MD-X-COVERED-CUT) (DESC "wall chart")
 (SYNONYM CHART MAP) (ADJECTIVE WALL)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-WALLCHART-F)>

<OBJECT MD-X-DRIPCAN (IN MD-X-COVERED-CUT) (DESC "drip can")
 (SYNONYM CAN PAIL) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (ACTION MD-X-DRIPCAN-F)>

<ROOM MD-X-NOTICE-VAULT (IN ROOMS)
 (DESC "Notice Vault") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water has reached only the first brick inside the vault. A pledge board and a magnifier stand above the mark. Paths lead west to Covered Cut; north to Pocket Garden.")
 (WEST TO MD-X-COVERED-CUT)
 (NORTH TO MD-X-POCKET-GARDEN)>

<OBJECT MD-X-PLEDGE (IN MD-X-NOTICE-VAULT) (DESC "pledge board")
 (SYNONYM BOARD PLACARD) (ADJECTIVE PLEDGE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-PLEDGE-F)>

<OBJECT MD-X-GLASS (IN MD-X-NOTICE-VAULT) (DESC "brass magnifier")
 (SYNONYM MAGNIFIER LENS) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (ACTION MD-X-GLASS-F)>

<ROOM MD-X-LISTENING-POST (IN ROOMS)
 (DESC "Listening Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "The steps curve under the neighboring road. An ear trumpet and a gauge drum are clamped to opposite walls. Paths lead south to Covered Cut; east to Pocket Garden; north to Tea Corner.")
 (SOUTH TO MD-X-COVERED-CUT)
 (EAST TO MD-X-POCKET-GARDEN)
 (NORTH TO MD-X-TEA-CORNER)>

<OBJECT MD-X-TRUMPET (IN MD-X-LISTENING-POST) (DESC "ear trumpet")
 (SYNONYM TRUMPET HORN) (ADJECTIVE EAR)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-TRUMPET-F)>

<OBJECT MD-X-GAUGEDRUM (IN MD-X-LISTENING-POST) (DESC "gauge drum")
 (SYNONYM DRUM ROLLER) (ADJECTIVE GAUGE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-GAUGEDRUM-F)>

<ROOM MD-X-POCKET-GARDEN (IN ROOMS)
 (DESC "Pocket Garden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Under a rectangle of sky, rain has found a small garden. The stone planter almost hides the colors on a pottery pinwheel. Paths lead south to Notice Vault; west to Listening Post; north to Coat Ramp.")
 (SOUTH TO MD-X-NOTICE-VAULT)
 (WEST TO MD-X-LISTENING-POST)
 (NORTH TO MD-X-COAT-RAMP)>

<OBJECT MD-X-PLANTER (IN MD-X-POCKET-GARDEN) (DESC "stone planter")
 (SYNONYM PLANTER POT) (ADJECTIVE STONE)
 (FLAGS NDESCBIT) (ACTION MD-X-PLANTER-F)>

<OBJECT MD-X-PINWHEEL (IN MD-X-POCKET-GARDEN) (DESC "pottery pinwheel")
 (SYNONYM PINWHEEL SPINNER) (ADJECTIVE POTTERY)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-PINWHEEL-F)>

<ROOM MD-X-TEA-CORNER (IN ROOMS)
 (DESC "Tea Corner") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry window alcove makes a passable tea stand. A thermos and a chalk cup are set out for anyone coming off the wet route. Paths lead south to Listening Post; east to Coat Ramp; north to Junction Shelter.")
 (SOUTH TO MD-X-LISTENING-POST)
 (EAST TO MD-X-COAT-RAMP)
 (NORTH TO MD-X-JUNCTION-SHELTER)>

<OBJECT MD-X-THERMOS (IN MD-X-TEA-CORNER) (DESC "tea thermos")
 (SYNONYM THERMOS FLASK) (ADJECTIVE TEA)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-THERMOS-F)>

<OBJECT MD-X-CUP (IN MD-X-TEA-CORNER) (DESC "chalk cup")
 (SYNONYM CUP HOLDER) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT) (ACTION MD-X-CUP-F)>

<ROOM MD-X-COAT-RAMP (IN ROOMS)
 (DESC "Coat Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "Coats hang where the ramp draws a little warm air. A tag rail and a drip rug keep things in order, more or less. Paths lead south to Pocket Garden; west to Tea Corner.")
 (SOUTH TO MD-X-POCKET-GARDEN)
 (WEST TO MD-X-TEA-CORNER)>

<OBJECT MD-X-TAGS (IN MD-X-COAT-RAMP) (DESC "tag rail")
 (SYNONYM RAIL TICKETS) (ADJECTIVE TAG)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-TAGS-F)>

<OBJECT MD-X-RUG (IN MD-X-COAT-RAMP) (DESC "drip rug")
 (SYNONYM RUG RUNNER) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (ACTION MD-X-RUG-F)>

<ROOM MD-X-JUNCTION-SHELTER (IN ROOMS)
 (DESC "Junction Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "The exit bar here is painted yellow, a useful color in the dark. A tally tray stands underneath to catch people's arrival slips. Paths lead south to Tea Corner. The crossing north leads back to the triage when open.")
 (SOUTH TO MD-X-TEA-CORNER)
 (NORTH TO MD-TRIAGE IF MD-X-CIVIC-OPEN ELSE "The shelter bar is still down.")>

<OBJECT MD-X-SHELTERBAR (IN MD-X-JUNCTION-SHELTER) (DESC "shelter bar")
 (SYNONYM BAR LEVER) (ADJECTIVE SHELTER)
 (FLAGS NDESCBIT) (ACTION MD-X-SHELTERBAR-F)>

<OBJECT MD-X-TALLY (IN MD-X-JUNCTION-SHELTER) (DESC "tally tray")
 (SYNONYM TRAY) (ADJECTIVE TALLY)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-X-TALLY-F)>
