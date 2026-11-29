;"Clinic wing: room topology and parser vocabulary."

<ROOM MD-X-RAIN-PORCH (IN ROOMS)
 (DESC "Rain Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Boot marks lead under the porch instead of into the rain. A dosing bowl and a boot scraper have both caught more water than intended. Paths lead east to Night Pharmacy; north to Children's Hall; west to the ambulance bay.")
 (EAST TO MD-X-NIGHT-PHARMACY)
 (NORTH TO MD-X-CHILDRENS-HALL)
 (WEST TO MD-AMBULANCE-BAY)>

<OBJECT MD-X-BOWL (IN MD-X-RAIN-PORCH) (DESC "dosing bowl")
 (SYNONYM BOWL BASIN) (ADJECTIVE DOSING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOWL-F)>

<OBJECT MD-X-SCRAPER (IN MD-X-RAIN-PORCH) (DESC "boot scraper")
 (SYNONYM SCRAPER GRATE) (ADJECTIVE BOOT)
 (FLAGS NDESCBIT) (ACTION MD-X-SCRAPER-F)>

<ROOM MD-X-NIGHT-PHARMACY (IN ROOMS)
 (DESC "Night Pharmacy") (FLAGS RLANDBIT ONBIT)
 (LDESC "The room behind the shutters is brighter than the street. A supply stamp sits beside a box of sealed orders. Paths lead west to Rain Porch; north to Toy Repair Room.")
 (WEST TO MD-X-RAIN-PORCH)
 (NORTH TO MD-X-TOY-REPAIR-ROOM)>

<OBJECT MD-X-PHARMSTAMP (IN MD-X-NIGHT-PHARMACY) (DESC "supply stamp")
 (SYNONYM STAMP SEAL) (ADJECTIVE SUPPLY)
 (FLAGS NDESCBIT) (ACTION MD-X-PHARMSTAMP-F)>

<OBJECT MD-X-ORDERS (IN MD-X-NIGHT-PHARMACY) (DESC "order box")
 (SYNONYM BOX CARTON) (ADJECTIVE ORDER)
 (FLAGS NDESCBIT READBIT CONTBIT DOORBIT) (ACTION MD-X-ORDERS-F)>

<ROOM MD-X-CHILDRENS-HALL (IN ROOMS)
 (DESC "Children's Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone painted the height marks low enough for children to compare. A call button sits below the shortest mark. Paths lead south to Rain Porch; east to Toy Repair Room; north to Quiet Stair.")
 (SOUTH TO MD-X-RAIN-PORCH)
 (EAST TO MD-X-TOY-REPAIR-ROOM)
 (NORTH TO MD-X-QUIET-STAIR)>

<OBJECT MD-X-HEIGHTMARKS (IN MD-X-CHILDRENS-HALL) (DESC "height marks")
 (SYNONYM MARKS RULER) (ADJECTIVE HEIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-HEIGHTMARKS-F)>

<OBJECT MD-X-NURSEBUTTON (IN MD-X-CHILDRENS-HALL) (DESC "call button")
 (SYNONYM BUTTON BUZZER) (ADJECTIVE CALL)
 (FLAGS NDESCBIT) (ACTION MD-X-NURSEBUTTON-F)>

<ROOM MD-X-TOY-REPAIR-ROOM (IN ROOMS)
 (DESC "Toy Repair Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Broken playthings come here instead of the bin. A wooden tram and a spring tin stand side by side on a clean patch of bench. Paths lead south to Night Pharmacy; west to Children's Hall; north to Recovery Nook.")
 (SOUTH TO MD-X-NIGHT-PHARMACY)
 (WEST TO MD-X-CHILDRENS-HALL)
 (NORTH TO MD-X-RECOVERY-NOOK)>

<OBJECT MD-X-TOYTRAM (IN MD-X-TOY-REPAIR-ROOM) (DESC "wooden tram")
 (SYNONYM TRAM MODEL) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION MD-X-TOYTRAM-F)>

<OBJECT MD-X-SPRINGTIN (IN MD-X-TOY-REPAIR-ROOM) (DESC "spring tin")
 (SYNONYM TIN TUB) (ADJECTIVE SPRING)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-SPRINGTIN-F)>

<ROOM MD-X-QUIET-STAIR (IN ROOMS)
 (DESC "Quiet Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair holds one long breath between the busy floors. An evacuation plan is fixed beneath a hooded lamp. Paths lead south to Children's Hall; east to Recovery Nook; north to Boiler Walk.")
 (SOUTH TO MD-X-CHILDRENS-HALL)
 (EAST TO MD-X-RECOVERY-NOOK)
 (NORTH TO MD-X-BOILER-WALK)>

<OBJECT MD-X-PLAN (IN MD-X-QUIET-STAIR) (DESC "evacuation plan")
 (SYNONYM PLAN DIAGRAM) (ADJECTIVE EVACUATION)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-PLAN-F)>

<OBJECT MD-X-HOOD (IN MD-X-QUIET-STAIR) (DESC "hooded lamp")
 (SYNONYM LAMP SHADE) (ADJECTIVE HOODED)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-HOOD-F)>

<ROOM MD-X-RECOVERY-NOOK (IN ROOMS)
 (DESC "Recovery Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bedroll stand is almost empty. A humming mug sits beside it with the pleasant smell of something that is not disinfectant. Paths lead south to Toy Repair Room; west to Quiet Stair; north to Roof Annex.")
 (SOUTH TO MD-X-TOY-REPAIR-ROOM)
 (WEST TO MD-X-QUIET-STAIR)
 (NORTH TO MD-X-ROOF-ANNEX)>

<OBJECT MD-X-BEDROLL (IN MD-X-RECOVERY-NOOK) (DESC "bedroll stand")
 (SYNONYM STAND SHELF) (ADJECTIVE BEDROLL)
 (FLAGS NDESCBIT) (ACTION MD-X-BEDROLL-F)>

<OBJECT MD-X-HUMMINGMUG (IN MD-X-RECOVERY-NOOK) (DESC "humming mug")
 (SYNONYM MUG CUP) (ADJECTIVE HUMMING)
 (FLAGS NDESCBIT) (ACTION MD-X-HUMMINGMUG-F)>

<ROOM MD-X-BOILER-WALK (IN ROOMS)
 (DESC "Boiler Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hot bricks take the chill off the narrow walk. A spill gong and a pressure ribbon hang where anybody climbing the stairs can reach them. Paths lead south to Quiet Stair; east to Roof Annex.")
 (SOUTH TO MD-X-QUIET-STAIR)
 (EAST TO MD-X-ROOF-ANNEX)>

<OBJECT MD-X-GONG (IN MD-X-BOILER-WALK) (DESC "spill gong")
 (SYNONYM GONG DISC) (ADJECTIVE SPILL)
 (FLAGS NDESCBIT) (ACTION MD-X-GONG-F)>

<OBJECT MD-X-RIBBON (IN MD-X-BOILER-WALK) (DESC "pressure ribbon")
 (SYNONYM RIBBON STREAMER) (ADJECTIVE PRESSURE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-RIBBON-F)>

<ROOM MD-X-ROOF-ANNEX (IN ROOMS)
 (DESC "Roof Annex") (FLAGS RLANDBIT ONBIT)
 (LDESC "The annex stands at the back of the roof where the wind is weakest. The roof slider and a folded stretcher wait by the crossing east. Paths lead south to Recovery Nook; west to Boiler Walk. The crossing east leads back to the clinic roof when open.")
 (SOUTH TO MD-X-RECOVERY-NOOK)
 (WEST TO MD-X-BOILER-WALK)
 (EAST TO MD-CLINIC-ROOF IF MD-X-CLINIC-OPEN ELSE "The roof slider still holds the crossing shut.")>

<OBJECT MD-X-SLIDER (IN MD-X-ROOF-ANNEX) (DESC "roof slider")
 (SYNONYM SLIDER SLIDE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT) (ACTION MD-X-SLIDER-F)>

<OBJECT MD-X-FOLDED (IN MD-X-ROOF-ANNEX) (DESC "folded stretcher")
 (SYNONYM STRETCHER LITTER) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-FOLDED-F)>
