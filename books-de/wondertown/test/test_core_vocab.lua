local Walk=require('tests.story_walk')
local cases={
 {'HALF_FINISHED_TOYS','halbfertiges spielzeug'},{'OIL_CAN','ölkännchen'},
 {'DOLL_ARM','porzellanpuppenarm'},{'DOLL_HEAD','porzellanpuppenkopf'},{'SCARF','wollschal'},
 {'MAILBOX','roter briefkasten'},{'NUTMEG','füchsin'},{'LETTER','brief'},{'STRING_BALL','garnkugel'},{'SHOP_WINDOW','schaufenster'},
 {'TOOL_RACK','wandregal'},{'BENCH_SHELF','werkzeugbank'},{'COBWEBS','spinnweben'},{'WORKSHOP_BUILDING','werkstattgebäude'},
 {'STREETLAMP','straßenlampe'},{'KEY_HOOK','schlüsselhaken'},{'MOON','wintermond'},
 {'KEY_SLOT','schlüsselloch'},{'SNOW','schnee'},{'VARNISH_POT','lack'},
 {'SCRAP_PILES','stapel'},{'MAKESHIFT_STEPS','steigstufen'},{'STUDY_DESK','holzschreibtisch'},
 {'LADDER_MECH','leitermechanismus'},{'LOFT_LADDER','loftleiter'},{'DISPLAY_CASE','glasvitrine'},
}
local w=Walk.new('books-de.wondertown.wondertown',97)
local e=w.env
for _,case in ipairs(cases) do
 local obj=assert(e[case[1]],case[1]);local old=e.LOC(obj)
 e.MOVE(obj,e.HERE);e.FCLEAR(obj,e.INVISIBLE)
 local out=w:command('untersuche '..case[2])
 assert(e.PRSO==obj,case[1]..' matched the wrong object: '..out)
 e.MOVE(obj,old)
end
print("ok - German Wondertown core object nouns")
