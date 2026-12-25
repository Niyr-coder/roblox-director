-- Pending. Lune only. Not mapped in the Rojo hierarchy.
local Q=require("./Quest")
local W=require("./World")
local story=require("./Story")
local world=W.make(147,5)
for _,route in {"fleet","clinic"} do
    local q=Q.new(world.key,story.revision)
    local function send(rev,id,action)
        return Q.advance(q,world.key,story.revision,world.targets,rev,id,action)
    end
    assert(not send(0,1,"report"))
    assert(not send(0,2,route))
    assert(send(0,1,route))
    assert(q.rev==1 and q.target==world.targets[route] and q.stage=="active")
    assert(not send(0,1,route))
    local other=if route=="fleet" then "clinic" else "fleet"
    assert(not send(1,world.targets[other],"light"))
    assert(not Q.advance(q,"wrong",story.revision,world.targets,1,q.target,"light"))
    assert(not Q.advance(q,world.key,story.revision+1,world.targets,1,q.target,"light"))
    assert(send(1,q.target,"light"))
    assert(q.marks==0 and q.stage=="report")
    assert(send(2,1,"report"))
    assert(not send(2,1,"report") and not send(3,1,"report"))
    assert(q.marks==1 and q.paid and q.rev==3 and story.speak[route.."End"])
    local copy=Q.snapshot(q)
    copy.marks=999
    assert(q.marks==1)
end
local a,b=Q.new("x",1),Q.new("x",1)
assert(not Q.advance(a,"x",1,{},0,1,"fleet"))
assert(Q.advance(a,"x",1,world.targets,0,1,"fleet"))
assert(b.stage=="offer" and b.rev==0)
