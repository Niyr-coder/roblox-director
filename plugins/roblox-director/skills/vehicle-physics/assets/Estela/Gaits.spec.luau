local G=require("./Gaits")
assert(G.advance(0.75,1,4)==0)
assert(G.advance(0.5,0,4)==0.5)
assert(not pcall(G.advance,0,1,0))
assert(not pcall(G.sample,"walk",0,"unknown"))
for i=0,99 do
    local phase=i/100
    local a,u,h=G.sample("trot",phase,"HL")
    local b,v,j=G.sample("trot",phase,"FR")
    assert(a==b and u==v and h==j)
    assert(h>=0 and h<=1.000001)
    if a then assert(h==0) end
    assert(G.sample("canterLeft",phase,"FL")==G.sample("canterRight",phase,"FR"))
end
local on,progress=G.sample("canterRight",0.54,"FR")
assert(on and progress==0)
