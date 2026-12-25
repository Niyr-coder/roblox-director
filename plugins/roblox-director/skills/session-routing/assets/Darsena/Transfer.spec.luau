local tx=require("./Transfer")
local p={schema=1,user=7,rev=0,epoch=1,owner="A",phase="active",
    stock={ore=20,energy=10,plates=0,capacity=6,progress=0,cursor=0,recipe=1}}
local seal={op="seal",ticket="T",worker="A",user=7,rev=0,epoch=1,now=3,route="R",place=20,deadline=90}
local frozen=tx.apply(p,seal)
assert(frozen.phase=="transit" and frozen.stock.progress==3)
assert(p.phase=="active" and p.stock.progress==0)
assert(tx.apply(frozen,seal)==nil)
assert(tx.apply(frozen,{op="settle",user=7,worker="A",rev=1,epoch=1,now=4})==nil)
local claim={op="claim",ticket="T",worker="B",user=7,rev=1,epoch=1,now=12,route="R",place=20}
for key,value in pairs({user=8,place=21,route="X",ticket="X",now=90,epoch=2,rev=0}) do
    local invalid=table.clone(claim)
    invalid[key]=value
    assert(tx.apply(frozen,invalid)==nil)
end
local destination=tx.apply(frozen,claim)
assert(destination.stock.plates==2 and destination.stock.progress==2)
assert(destination.owner=="B" and destination.epoch==2 and destination.rev==2)
local replay,why=tx.apply(destination,claim)
assert(replay==destination and why=="replayed")
local recover={op="recover",ticket="T",user=7,worker="C",rev=1,epoch=1,now=89}
assert(tx.apply(frozen,recover)==nil)
recover.now=90
assert(tx.apply(destination,recover)==nil)
local restored=tx.apply(frozen,recover)
assert(restored.owner=="C" and restored.epoch==2)
assert(tx.apply(restored,claim)==nil)
assert(tx.apply(destination,{op="settle",user=7,worker="A",rev=2,epoch=2,now=13})==nil)
