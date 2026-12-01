local Walk=require("tests.story_walk")
local Evacuation=require("books.last-door-of-battleworld.test.evacuation_walk")
local module="books.last-door-of-battleworld.last-door-of-battleworld"
local function out(w, command, text)
    local result=w:command(command)
    assert(type(result)=="string" and result:find("%S"),command.." returned no prose")
    if text then
        assert(result:lower():find(text:lower(),1,true),command.." in "..w:room()..": "..result.."; expected "..text)
    end
    return result
end
local rooms={
    BWD_HINGE={name="Hinge Mouth",object="iron hinge",proof="worn to a bright half-moon",edges={{"east","west","BWD_NAILS"},{"down","up","BWD_DRAIN"}}},
    BWD_NAILS={name="Nail Hall",object="flood nails",proof="green; the water must have",edges={{"west","east","BWD_HINGE"},{"north","south","BWD_SLUICE"},{"east","west","BWD_BENCH"}}},
    BWD_SLUICE={name="Sluice Shelf",object="sluice gauge",proof="a safe depth",edges={{"south","north","BWD_NAILS"},{"east","west","BWD_MEASURE"},{"west","east","BWD_COUNTER"}}},
    BWD_COUNTER={name="Intake Counter",object="intake counter",proof="circle cut into the felt",edges={{"east","west","BWD_SLUICE"},{"south","north","BWD_DRAIN"}}},
    BWD_DRAIN={name="Drain Pit",object="piston pump",proof="to a channel farther down",edges={{"up","down","BWD_HINGE"},{"north","south","BWD_COUNTER"}}},
    BWD_BENCH={name="Wire Bench",object="wire bench",proof="fine strand. A warning signal",edges={{"west","east","BWD_NAILS"},{"north","south","BWD_MEASURE"},{"east","west","BWD_CABINET"}}},
    BWD_MEASURE={name="Measuring Alcove",object="depth peg",proof="is safe footing. Below it",edges={{"west","east","BWD_SLUICE"},{"south","north","BWD_BENCH"},{"north","south","BWD_RAG"}}},
    BWD_CABINET={name="Reed Cupboard",object="reed cupboard",proof="spring catch, not a lock",edges={{"west","east","BWD_BENCH"},{"north","south","BWD_TELLTALE"}}},
    BWD_TELLTALE={name="Pressure Telltale",object="pressure strip",proof="Two short notes meant shelter,",edges={{"south","north","BWD_CABINET"},{"west","east","BWD_RAG"},{"north","south","BWD_ROTOR"}}},
    BWD_RAG={name="Rag Grating",object="rag grating",proof="drainage channel, not a doorway",edges={{"south","north","BWD_MEASURE"},{"east","west","BWD_TELLTALE"},{"north","south","BWD_WIND"}}},
    BWD_ROTOR={name="Wind Rotor",object="wind rotor",proof="in the near slot. That",edges={{"south","north","BWD_TELLTALE"},{"west","east","BWD_WIND"},{"north","south","BWD_LOOKOUT"}}},
    BWD_WIND={name="Still-Air Recess",object="paper wind sock",proof="fold the echoes inward. You",edges={{"south","north","BWD_RAG"},{"east","west","BWD_ROTOR"}}},
    BWD_LOOKOUT={name="Line Lookout",object="shelter crank",proof="A label reads RIDGE WARNING.",edges={{"south","north","BWD_ROTOR"}}},
    BWD_CHALK={name="Chalk Court",object="chalk slate",proof="wrote down names, not numbers",edges={{"west","east","BWD_WARM"},{"north","south","BWD_TALLY"}}},
    BWD_WARM={name="Warming Bench",object="stone warmer",proof="hot, the sides just right",edges={{"east","west","BWD_CHALK"},{"north","south","BWD_BREAD"},{"west","east","BWD_ROOK"}}},
    BWD_TALLY={name="Bedding Ward",object="bedding tally",proof="REN + GRANDFATHER: RED BIRD.",edges={{"south","north","BWD_CHALK"},{"east","west","BWD_SLEEP"},{"west","east","BWD_BREAD"}}},
    BWD_SLEEP={name="Blanket Store",object="bedding basket",proof="a neat shallow notch. A",edges={{"west","east","BWD_TALLY"},{"north","south","BWD_SILL"}}},
    BWD_SILL={name="Child’s Sill",object="measuring ribbon",proof="Ren’s chin. The last one",edges={{"south","north","BWD_SLEEP"},{"down","up","BWD_PLAY"}}},
    BWD_BREAD={name="Bread Steps",object="bread clamp",proof="bread with one hand, the",edges={{"south","north","BWD_WARM"},{"east","west","BWD_TALLY"},{"north","south","BWD_QUEUE"}}},
    BWD_ROOK={name="The Rookery",object="nest cord",proof="at the red-bird loop. Families",edges={{"east","west","BWD_WARM"},{"north","south","BWD_APRON"}}},
    BWD_APRON={name="Rain Apron",object="apron chain",proof="in the gutter so water",edges={{"south","north","BWD_ROOK"},{"east","west","BWD_QUEUE"},{"north","south","BWD_RIVER"}}},
    BWD_QUEUE={name="Queue Shelter",object="queue rail",proof="at the corner where families",edges={{"south","north","BWD_BREAD"},{"west","east","BWD_APRON"},{"east","west","BWD_CHAPEL"},{"north","south","BWD_PLAY"}}},
    BWD_CHAPEL={name="Mending Chapel",object="mending needle",proof="so it won’t split thick",edges={{"west","east","BWD_QUEUE"},{"north","south","BWD_QUILT"}}},
    BWD_QUILT={name="Quilt Table",object="quilt frame",proof="can hold a household’s blankets together",edges={{"south","north","BWD_CHAPEL"},{"west","east","BWD_PLAY"}}},
    BWD_PLAY={name="Play Court",object="hopscotch line",proof="an extra footprint in it",edges={{"up","down","BWD_SILL"},{"south","north","BWD_QUEUE"},{"east","west","BWD_QUILT"},{"west","east","BWD_RIVER"}}},
    BWD_RIVER={name="River Window",object="crew hook",proof="a rope that runs through the wall",edges={{"south","north","BWD_APRON"},{"east","west","BWD_PLAY"}}},
    BWD_WAKE={name="Wake Walk",object="wake handrail",proof="where a place on the",edges={{"north","south","BWD_LENS"},{"east","west","BWD_CHEST"}}},
    BWD_LENS={name="Lens Stair",object="glass eye",proof="tiny clock. It records one",edges={{"south","north","BWD_WAKE"},{"north","south","BWD_HALL"},{"east","west","BWD_PRINT"}}},
    BWD_CHEST={name="Supply Cradle",object="paper sleeve",proof="blank strip from curling in",edges={{"west","east","BWD_WAKE"},{"north","south","BWD_PRINT"}}},
    BWD_HALL={name="Inkless Hall",object="pressure ruler",proof="at the same point every",edges={{"south","north","BWD_LENS"},{"east","west","BWD_WHISPER"},{"north","south","BWD_CUSTODY"}}},
    BWD_PRINT={name="Print Queue",object="printing rack",proof="recording one strip at a",edges={{"west","east","BWD_LENS"},{"south","north","BWD_CHEST"},{"north","south","BWD_WHISPER"}}},
    BWD_WHISPER={name="Listening Booth",object="copper ear trumpet",proof="its source instead of out",edges={{"west","east","BWD_HALL"},{"south","north","BWD_PRINT"},{"north","south","BWD_REGISTER"},{"east","west","BWD_CLOAK"}}},
    BWD_CLOAK={name="Cloak Pocket",object="conductor sleeve",proof="there is a repaired seam,",edges={{"west","east","BWD_WHISPER"},{"north","south","BWD_REDACTOR"}}},
    BWD_CUSTODY={name="Custody Drawer",object="custody plate",proof="THE ORIGINAL. In smaller type:",edges={{"south","north","BWD_HALL"},{"east","west","BWD_REGISTER"},{"north","south","BWD_COUNTERFOIL"}}},
    BWD_REGISTER={name="Voice Register",object="voice register",proof="command to stay; the repeat",edges={{"south","north","BWD_WHISPER"},{"west","east","BWD_CUSTODY"},{"east","west","BWD_REDACTOR"}}},
    BWD_REDACTOR={name="Printing Bed",object="printing bed",proof="strip tight enough to record a pressure impression",edges={{"south","north","BWD_CLOAK"},{"west","east","BWD_REGISTER"},{"north","south","BWD_SERVICE"}}},
    BWD_COUNTERFOIL={name="Counterfoil Cage",object="counterfoil spool",proof="makes the repeat length visible",edges={{"south","north","BWD_CUSTODY"},{"east","west","BWD_SERVICE"}}},
    BWD_SERVICE={name="Service Hatch",object="service speaker",proof="travel down the slot to",edges={{"south","north","BWD_REDACTOR"},{"west","east","BWD_COUNTERFOIL"}}},
}

-- A second, object-specific parser action for every exploratory fixture.
local experiments={
    BWD_HINGE={"push iron hinge","The hinge turns half an inch"},
    BWD_NAILS={"touch flood nails","The highest nail has a wire"},
    BWD_SLUICE={"touch sluice gauge","the treads on the crossing are clear"},
    BWD_COUNTER={"touch intake counter","The felt is only damp at"},
    BWD_BENCH={"touch wire bench","A thumbnail catches in the groove"},
    BWD_MEASURE={"touch depth peg","Your finger traces a set of"},
    BWD_TELLTALE={"listen to pressure strip","Click, click. It is the same"},
    BWD_RAG={"pull rag grating","The grating is pinned from below"},
    BWD_WIND={"listen to paper wind sock","separated from the rush of wind"},
    BWD_CHALK={"read chalk slate","The first names have a red"},
    BWD_WARM={"touch stone warmer","The heat travels under your fingernails"},
    BWD_SILL={"touch measuring ribbon","Someone left the last knot loose"},
    BWD_BREAD={"push bread clamp","The clamp opens. You leave the"},
    BWD_ROOK={"pull nest cord","The cord springs back"},
    BWD_APRON={"listen to apron chain","Between the drops you hear someone"},
    BWD_QUEUE={"touch queue rail","A low notch is deep enough"},
    BWD_CHAPEL={"touch mending needle","The needle rocks in the cork"},
    BWD_PLAY={"touch hopscotch line","Chalk comes away on your palm"},
    BWD_WAKE={"touch wake handrail","The next tremor holds itself to"},
    BWD_LENS={"listen to glass eye","The pupil rocks three times and"},
    BWD_HALL={"touch pressure ruler","A series of identical hills presses"},
    BWD_PRINT={"push printing rack","One empty clip advances. Its click"},
    BWD_CLOAK={"touch conductor sleeve","Your fingers find the place an"},
    BWD_REGISTER={"read voice register","The same mark appears for every"},
    BWD_COUNTERFOIL={"listen to counterfoil spool","After three clicks the spool pauses,"},
}

local reached, resolved = {}, {}
local function see(w, name, text)
    return out(w,"examine "..name,text)
end
local function card(w, command, present)
    local menu=w.game:resume("choices")
    assert(menu.ok,menu.error)
    for _, c in ipairs(menu.choices) do
        if c.command==command then
            assert(present~=false,"premature choice: "..command)
            assert(c.id:find("^bwd%."),"expected an authored choice for "..command)
            return c
        end
    end
    assert(present==false,"missing choice: "..command.." at "..w:room())
end
local function choose(w, command, text)
    local c=card(w,command)
    local pick=w.game:resume("choice-select:"..c.id)
    assert(pick.ok and pick.command==command)
    local roomName
    for key, detail in pairs(rooms) do if detail.name==text then roomName=key end end
    if not roomName then return out(w,command,text) end
    local result=out(w,command)
    assert(w.env.HERE==w.env[roomName], "wrong room after "..command..": "..result)
    return result
end
local function move(w, d, expected)
    card(w,d)
    local r=out(w,d)
    assert(w.env.HERE==w.env[expected],"wrong exit to "..expected.." by "..d.." from "..w:room()..": "..r)
end
local function audit(w, root)
    local e=w.env
    local checked={}
    local function walk(key)
        if checked[key] then return end
        checked[key],reached[key]=true,true
        assert(e.HERE==e[key])
        local inspect=rooms[key]
        local described=out(w,"look",inspect.object)
        if key=="BWD_SLUICE" then
            assert(described:find("below the blue mark",1,true) and not described:find("against its stop",1,true))
        elseif key=="BWD_MEASURE" or key=="BWD_TELLTALE" or key=="BWD_RAG" then
            assert(described:find("fallen below the treads",1,true) and not described:find("once the water falls",1,true))
        end
        assert(#described>20,"missing room prose: "..described)
        card(w,"examine "..inspect.object)
        out(w,"examine "..inspect.object,inspect.proof)
        assert(e.PRSO==e[key.."_PROP"],"name did not reach its handler: "..inspect.object)
        local exp=experiments[key]
        if exp then
            card(w,exp[1])
            out(w,exp[1],exp[2])
            assert(e.PRSO==e[key.."_PROP"],"alternate verb hit the wrong object")
        end
        resolved[inspect.object]=true
        for _,edge in ipairs(inspect.edges) do
            local dest=edge[3]
            move(w,edge[1],dest)
            walk(dest)
            move(w,edge[2],key)
        end
    end
    walk(root)
end

local w=Walk.new(module,97)
local e=w.env
for _, command in ipairs({"choose spider-man","take coil","north"}) do out(w,command) end
out(w,"east","Repair the ridge shield")
assert(e.HERE==e.RIDGE)
card(w,"east",false)
out(w,"put coil in relay")
choose(w,"east","Hinge Mouth")
choose(w,"east","Nail Hall")
choose(w,"east","Wire Bench")
choose(w,"north","Measuring Alcove")
card(w,"north",false)
out(w,"look","Water covers the crossing treads")
out(w,"north","submerged")
assert(e.HERE==e.BWD_MEASURE)
for _, step in ipairs({"west","west","south"}) do choose(w,step) end
assert(e.HERE==e.BWD_DRAIN)
choose(w,"push piston pump","under the blue mark")
out(w,"push piston pump","Only a trickle")
assert(e.BWD_DRAIN_LOW)
choose(w,"up","Hinge Mouth")
audit(w,"BWD_HINGE")
for _, step in ipairs({"east","east","east"}) do choose(w,step) end
card(w,"take ceramic reed",false)
out(w,"take ceramic reed","can't see")
choose(w,"open reed cupboard","ceramic reed")
choose(w,"take ceramic reed","Taken")
see(w,"ceramic reed","enamel")
resolved["ceramic reed"]=true
out(w,"drop ceramic reed","Dropped")
choose(w,"take ceramic reed","Taken")
for _, step in ipairs({"north","north","north"}) do choose(w,step) end
card(w,"turn shelter crank",false)
out(w,"turn shelter crank","bare rotor clatters")
assert(not e.BWD_RIDGE_SENT)
choose(w,"south","Wind Rotor")
choose(w,"fit ceramic reed in wind rotor","humming")
assert(e.LOC(e.BWD_REED)==e.BWD_ROTOR_PROP)
choose(w,"north","Line Lookout")
choose(w,"turn shelter crank","smaller hand")
out(w,"turn shelter crank","two knocks")
out(w,"look","camp is answering")
assert(e.BWD_RIDGE_SENT)
-- Repeated hands-on interaction should neither duplicate nor consume the reed.
choose(w,"south","Wind Rotor")
out(w,"take ceramic reed","Leave the reed")
assert(e.LOC(e.BWD_REED)==e.BWD_ROTOR_PROP)
for _, step in ipairs({"south","south","west","west","west","west"}) do choose(w,step) end
assert(e.HERE==e.RIDGE)

for _,step in ipairs({"north","north","pull winch","north","examine scales","take clapper","west"}) do out(w,step) end
assert(e.HERE==e.VILLAGE and e.EVACUATED)
choose(w,"west","Chalk Court")
audit(w,"BWD_CHALK")
for _,step in ipairs({"west","west","north","north"}) do choose(w,step) end
assert(e.HERE==e.BWD_RIVER)
card(w,"pull crew hook",false)
out(w,"pull crew hook","loose blankets")
for _,step in ipairs({"east","east"}) do choose(w,step) end
assert(e.HERE==e.BWD_QUILT)
card(w,"pull quilt frame",false)
out(w,"pull quilt frame","which ones belong together")
for _,step in ipairs({"west","up","south"}) do choose(w,step) end
assert(e.HERE==e.BWD_SLEEP)
out(w,"put clapper in bedding basket","will not fit")
assert(e.LOC(e.CLAPPER)==e.WINNER)
for _,step in ipairs({"west","south","west","west"}) do choose(w,step) end
assert(e.HERE==e.BWD_ROOK)
choose(w,"take red bird tag","Taken")
see(w,"red bird tag","crooked wing")
resolved["red bird tag"]=true
for _,step in ipairs({"east","east","north","east"}) do choose(w,step) end
choose(w,"fit red bird tag in bedding basket","smaller one")
out(w,"take red bird tag","Leave its tag")
for _,step in ipairs({"north","down","east"}) do choose(w,step) end
choose(w,"pull quilt frame","without hiding its corner")
choose(w,"west","Play Court")
choose(w,"west","River Window")
choose(w,"pull crew hook","grandfather takes the weight")
out(w,"pull crew hook","sheltered path")
assert(e.BWD_BEDDING_SENT)
for _,step in ipairs({"south","south","east","east","east"}) do choose(w,step) end
assert(e.HERE==e.VILLAGE)

for _,step in ipairs({"east","north","north"}) do out(w,step) end
assert(e.HERE==e.BW_WORLDSHIP)
choose(w,"up","Wake Walk")
audit(w,"BWD_WAKE")
choose(w,"east","Supply Cradle")
card(w,"take blank strip",false)
choose(w,"open paper sleeve","blank strip")
choose(w,"take blank strip","Taken")
see(w,"blank strip","pressure")
resolved["blank strip"]=true
for _,step in ipairs({"north","north","east","north"}) do choose(w,step) end
assert(e.HERE==e.BWD_REDACTOR)
card(w,"fit blank strip in printing bed",false)
out(w,"fit blank strip in printing bed","You haven't heard the difference yourself yet")
assert(not e.BWD_SAMPLE_PRINTED and e.INQ(e.BWD_SAMPLE,e.WINNER))
choose(w,"north","Service Hatch")
out(w,"use service speaker","nothing to relay")
choose(w,"south","Printing Bed")
choose(w,"south","Cloak Pocket")
choose(w,"west","Listening Booth")
choose(w,"listen to copper ear trumpet","Nobody is taking a breath")
choose(w,"east","Cloak Pocket")
choose(w,"north","Printing Bed")
choose(w,"fit blank strip in printing bed","The original remains in custody")
assert(e.BWD_SAMPLE_PRINTED)
out(w,"inventory","printed strip")
out(w,"read printed strip","identical impressions")
choose(w,"north","Service Hatch")
out(w,"drop printed strip","Dropped")
card(w,"use service speaker",false)
out(w,"use service speaker","Bring the printed strip")
choose(w,"take printed strip","Taken")
out(w,"put clapper in slot","Only a printed strip")
assert(e.LOC(e.CLAPPER)==e.WINNER)
local snapshot=os.tmpname()
local saved, failure=pcall(function()
    assert(e.SAVE(snapshot))
    local typed=out(w,"put printed strip in slot","haven't answered yet")
    assert(e.BWD_WITNESS_SENT and e.LOC(e.BWD_SAMPLE)==e.BWD_SERVICE_PROP)
    assert(e.RESTORE(snapshot) and not e.BWD_WITNESS_SENT)
    assert(e.BWD_SAMPLE_PRINTED and e.LOC(e.BWD_SAMPLE)==e.WINNER)
    assert(choose(w,"use service speaker","haven't answered yet")==typed)
end)
os.remove(snapshot)
assert(saved,failure)
out(w,"use service speaker","has kept your copy")
assert(e.BWD_WITNESS_SENT and e.LOC(e.BWD_SAMPLE)==e.BWD_SERVICE_PROP)
out(w,"take printed strip","Leave it in the speaker")
for _,step in ipairs({"south","south","west","west","south","south","down"}) do choose(w,step) end
assert(e.HERE==e.BW_WORLDSHIP)

-- The original goal still works. All optional interventions have a distinct frame.
for _,step in ipairs({"south","south","examine mirror","turn mirror"}) do out(w,step) end
Evacuation.readyVillage(w,1)
out(w,"north")
local ending=out(w,"use loom","THE LAST DOOR STAYS OPEN")
assert(e.BW_WON==1 and w.finishes==1 and not w:running())
for _, phrase in ipairs({"two knocks to find each other","one bundle by its two corners","someone to say no"}) do
    assert(ending:find(phrase,1,true),ending)
end
local fresh=Walk.new(module,33)
for _,cmd in ipairs({"choose storm","take coil","north","put coil in relay","east","east","east","east",
    "open reed cupboard","take ceramic reed","north","north","fit ceramic reed in wind rotor","north"}) do
    out(fresh,cmd)
end
assert(not fresh.env.BWD_DRAIN_LOW)
out(fresh,"turn shelter crank","flooded duct swallows the sound")
assert(not fresh.env.BWD_RIDGE_SENT)
local n,o=0,0
for _ in pairs(reached) do n=n+1 end
for _ in pairs(resolved) do o=o+1 end
assert(n==38 and o==41,n.." rooms, "..o.." objects")
print(("ok - %d expanded rooms, %d interactive objects, every reciprocal passage, alternate routes, companion puzzle actions and three epilogue effects"):format(n,o))
