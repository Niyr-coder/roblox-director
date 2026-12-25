local L=require("./Ledger")
local G=require("./Grid")
local s=require("./Fixture")()
local function move(op,id,actor,x,z,q)
    return {id=id,op=op,actor=actor,item="d",house="north",x=x,z=z,q=q,rev=s.rev}
end
local function reason(cmd,expected)
    local out,status=L.apply(s,cmd,10)
    assert(status==expected,status)
    if out then s=out end
end
reason(move("place","p0","101",0,0,0),"door")
reason(move("place","p1","101",4,1,0),"bounds")
reason(move("place","p2","101",0,1,0),"overlap")
reason(move("place","p3","101",0/0,1,0),"invalid")
reason(move("place","p4","101",1,2,4),"bounds")
reason(move("place","p5","303",4,1,1),"permission")
assert(not s.items.d.pos and s.rev==0)
reason(move("place","p6","101",4,1,1),"applied")
local x,z=G.center("desk",s.items.d.pos)
assert(x==4.5 and z==2)
local stale=move("move","m0","101",1,2,0)
reason(move("move","m1","303",2,2,0),"applied")
reason(stale,"stale")
reason({op="store",id="take",rev=s.rev,actor="303",item="d",house="north"},"cannot_store")
reason({op="undo",id="u1",rev=s.rev,actor="101",ref="p6"},"changed")
reason({op="undo",id="u2",rev=s.rev,actor="303",ref="m1"},"applied")
assert(s.items.d.pos.x==4)
s.rooms.north.editors["303"]=nil
reason(move("move","m2","303",2,2,0),"permission")
local isolated=require("./Fixture")()
isolated.items.a.pos={x=1,z=0,q=0,house="north"}
isolated.items.c.pos={x=0,z=1,q=0,house="north"}
local legal,why=G.validate(isolated,"north")
assert(not legal and why=="no_path")
