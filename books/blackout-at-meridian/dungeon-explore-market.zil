;"Market galleries: room topology and parser vocabulary."

<ROOM MD-X-SIGN-RAIL (IN ROOMS)
 (DESC "Sign Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow rail runs above the arcade. The old price wheel and a shop sign still turn when the wind leans on them. Paths lead east to Dyer's Balcony; north to Invoice Bridge; down to the market arcade.")
 (EAST TO MD-X-DYERS-BALCONY)
 (NORTH TO MD-X-INVOICE-BRIDGE)
 (DOWN TO MD-MARKET-ARCADE)>

<OBJECT MD-X-PRICEWHEEL (IN MD-X-SIGN-RAIL) (DESC "price wheel")
 (SYNONYM WHEEL DIAL) (ADJECTIVE PRICE)
 (FLAGS NDESCBIT READBIT TURNBIT) (ACTION MD-X-PRICEWHEEL-F)>

<OBJECT MD-X-SHOPSIGN (IN MD-X-SIGN-RAIL) (DESC "painted sign")
 (SYNONYM SIGN SHINGLE) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SHOPSIGN-F)>

<ROOM MD-X-DYERS-BALCONY (IN ROOMS)
 (DESC "Dyer's Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "The balcony smells like wet wool. Two strips of different colors hang from a dye rack above a cork tray. Paths lead west to Sign Rail; north to Pigeon Eaves.")
 (WEST TO MD-X-SIGN-RAIL)
 (NORTH TO MD-X-PIGEON-EAVES)>

<OBJECT MD-X-DYERACK (IN MD-X-DYERS-BALCONY) (DESC "dye rack")
 (SYNONYM RACK RAILS) (ADJECTIVE DYE)
 (FLAGS NDESCBIT) (ACTION MD-X-DYERACK-F)>

<OBJECT MD-X-CORKTRAY (IN MD-X-DYERS-BALCONY) (DESC "cork tray")
 (SYNONYM TRAY PLATTER) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (ACTION MD-X-CORKTRAY-F)>

<ROOM MD-X-INVOICE-BRIDGE (IN ROOMS)
 (DESC "Invoice Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The counting loft used to make people walk its length to settle a bill. A carbon book is chained to a post. Paths lead south to Sign Rail; east to Pigeon Eaves; north to Packing Nursery.")
 (SOUTH TO MD-X-SIGN-RAIL)
 (EAST TO MD-X-PIGEON-EAVES)
 (NORTH TO MD-X-PACKING-NURSERY)>

<OBJECT MD-X-CARBONBOOK (IN MD-X-INVOICE-BRIDGE) (DESC "carbon book")
 (SYNONYM BOOK INVOICES) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-CARBONBOOK-F)>

<OBJECT MD-X-PAPERWEIGHT (IN MD-X-INVOICE-BRIDGE) (DESC "brass paperweight")
 (SYNONYM PAPERWEIGHT WEIGHT) (ADJECTIVE BRASS)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-CLOTH")
 (ACTION MD-X-PAPERWEIGHT-F)>

<ROOM MD-X-PIGEON-EAVES (IN ROOMS)
 (DESC "Pigeon Eaves") (FLAGS RLANDBIT ONBIT)
 (LDESC "The flue ledge has been claimed by birds. A bird bowl is braced against a funny little rain flute. Paths lead south to Dyer's Balcony; west to Invoice Bridge; north to Bakery Flue.")
 (SOUTH TO MD-X-DYERS-BALCONY)
 (WEST TO MD-X-INVOICE-BRIDGE)
 (NORTH TO MD-X-BAKERY-FLUE)>

<OBJECT MD-X-BIRDBOWL (IN MD-X-PIGEON-EAVES) (DESC "bird bowl")
 (SYNONYM BOWL DISH) (ADJECTIVE BIRD)
 (FLAGS NDESCBIT) (ACTION MD-X-BIRDBOWL-F)>

<OBJECT MD-X-FLUTE (IN MD-X-PIGEON-EAVES) (DESC "rain flute")
 (SYNONYM FLUTE PIPE) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT) (ACTION MD-X-FLUTE-F)>

<ROOM MD-X-PACKING-NURSERY (IN ROOMS)
 (DESC "Packing Nursery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Small crates lined with paper are stacked where the seedlings used to grow. A seed sieve and a twine reel still have the best light. Paths lead south to Invoice Bridge; east to Bakery Flue; north to Broker's Landing.")
 (SOUTH TO MD-X-INVOICE-BRIDGE)
 (EAST TO MD-X-BAKERY-FLUE)
 (NORTH TO MD-X-BROKERS-LANDING)>

<OBJECT MD-X-SIEVE (IN MD-X-PACKING-NURSERY) (DESC "seed sieve")
 (SYNONYM SIEVE SCREEN) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION MD-X-SIEVE-F)>

<OBJECT MD-X-REEL (IN MD-X-PACKING-NURSERY) (DESC "twine reel")
 (SYNONYM REEL ROLLER) (ADJECTIVE TWINE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-REEL-F)>

<ROOM MD-X-BAKERY-FLUE (IN ROOMS)
 (DESC "Bakery Flue") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bakery's old heat lingers up here. A cooling peel sticks out from beneath a brick timer. Paths lead south to Pigeon Eaves; west to Packing Nursery; north to Cold Gallery.")
 (SOUTH TO MD-X-PIGEON-EAVES)
 (WEST TO MD-X-PACKING-NURSERY)
 (NORTH TO MD-X-COLD-GALLERY)>

<OBJECT MD-X-PEEL (IN MD-X-BAKERY-FLUE) (DESC "cooling peel")
 (SYNONYM PEEL PADDLE) (ADJECTIVE COOLING)
 (FLAGS NDESCBIT) (ACTION MD-X-PEEL-F)>

<OBJECT MD-X-TIMER (IN MD-X-BAKERY-FLUE) (DESC "brick timer")
 (SYNONYM TIMER HOURGLASS) (ADJECTIVE BRICK)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-TIMER-F)>

<ROOM MD-X-BROKERS-LANDING (IN ROOMS)
 (DESC "Broker's Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two flights meet at the top of the counting loft. On this landing a whistle hangs over an empty fruit barrow. Paths lead south to Packing Nursery; east to Cold Gallery.")
 (SOUTH TO MD-X-PACKING-NURSERY)
 (EAST TO MD-X-COLD-GALLERY)>

<OBJECT MD-X-WHISTLE (IN MD-X-BROKERS-LANDING) (DESC "trade whistle")
 (SYNONYM WHISTLE PEA) (ADJECTIVE TRADE)
 (FLAGS NDESCBIT) (ACTION MD-X-WHISTLE-F)>

<OBJECT MD-X-BARROW (IN MD-X-BROKERS-LANDING) (DESC "fruit barrow")
 (SYNONYM BARROW TROLLEY) (ADJECTIVE FRUIT)
 (FLAGS NDESCBIT) (ACTION MD-X-BARROW-F)>

<ROOM MD-X-COLD-GALLERY (IN ROOMS)
 (DESC "Cold Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cold gallery gets its name from the door, not the wind. A painted catch beside it is reachable above the stack of frost cloth. Paths lead south to Bakery Flue; west to Broker's Landing. The crossing north leads back to the cold store when open.")
 (SOUTH TO MD-X-BAKERY-FLUE)
 (WEST TO MD-X-BROKERS-LANDING)
 (NORTH TO MD-COLD-STORE IF MD-X-MARKET-OPEN ELSE "The painted catch still holds the cold-store crossing.")>

<OBJECT MD-X-COLDCATCH (IN MD-X-COLD-GALLERY) (DESC "painted catch")
 (SYNONYM CATCH HOOK) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT) (ACTION MD-X-COLDCATCH-F)>

<OBJECT MD-X-CLOTH (IN MD-X-COLD-GALLERY) (DESC "frost cloth")
 (SYNONYM CLOTH FABRIC) (ADJECTIVE FROST)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-X-CLOTH-F)>
