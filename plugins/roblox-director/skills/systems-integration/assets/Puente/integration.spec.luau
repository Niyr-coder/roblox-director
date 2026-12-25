-- Only for a future, explicitly requested Lune run. Not included in Rojo.
local Services=require("./Services")
local Eq=require("./Equipment")
local contexts=require("./Contexts")
local events={}
local function service(name,needs,fail)
    return {needs=needs,start=function()
        if fail then error("refused") end
        table.insert(events,"+"..name)
        return function() table.insert(events,"-"..name) end
    end}
end
local function history() return table.concat(events,",") end
assert(not pcall(Services.start,{A=service("A",{"B"}),B=service("B",{"A"})}))
assert(not pcall(Services.start,{A=service("A",{"missing"})}))
assert(#events==0)
local specs={Data=service("D",{}),Bag=service("B",{"Data"}),HUD=service("H",{"Bag"},true)}
assert(not pcall(Services.start,specs))
assert(history()=="+D,+B,-B,-D")
table.clear(events)
specs.HUD=service("H",{"Bag"})
local shutdown=Services.start(specs)
shutdown()
shutdown()
assert(history()=="+D,+B,+H,-H,-B,-D")
local p=Eq.new({fox=true})
local state=contexts.new()
contexts.life(state,true)
local key=contexts.take(state,"menu")
local snap,changed=Eq.apply(p,1,0,"fox")
assert(changed and snap.equipped=="fox" and snap.rev==1)
assert(contexts.release(state,"menu",key))
local replay,mutates=Eq.apply(p,1,0,"fox")
assert(not mutates and replay.rev==1 and replay.status=="applied")
assert(contexts.resolve(state)=="play")
assert(Eq.apply(p,1,0,"none").status=="conflict")
assert(Eq.apply(p,2,0,"none").status=="stale")
assert(Eq.apply(p,3,1,"other").status=="denied")
assert(Eq.apply(p,5,1,"none").status=="resync")
for _,bad in {0,-1,1.1,0/0,math.huge,"4",{}} do
    assert(Eq.apply(p,bad,1,"none").status=="invalid")
end
assert(p.rev==1 and p.seq==3)
assert(Eq.apply(p,4,1,"fox").status=="unchanged")
assert(Eq.apply(p,5,1,"none").rev==2 and not p.equipped)
assert(Eq.apply(p,1,0,"fox").status=="resync")
assert(Eq.new({}).equipped==nil)
