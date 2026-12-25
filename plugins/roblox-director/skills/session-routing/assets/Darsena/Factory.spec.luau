local press=require("./Press")
local prices=require("./Prices")
local s={ore=20,energy=10,plates=0,capacity=6,progress=0,cursor=0,recipe=1}
local r,status=press.advance(s,40,false)
assert(r.plates==6 and r.ore==8 and r.energy==4 and r.progress==0 and status=="blocked")
assert(s.plates==0 and s.cursor==0)
r.plates=0
assert(press.advance(r,44,false).plates==0)
assert(press.advance(r,45,false).plates==1)
assert(press.advance(r,39,false)==nil)
assert(press.advance(s,0/0,false)==nil)
local big={ore=200000,energy=100000,plates=0,capacity=100000,progress=0,cursor=0,recipe=1}
local offline,reason=press.advance(big,43200,true)
assert(offline.plates==5760 and offline.cursor==43200 and reason=="capped")
assert(press.advance(offline,43200,true).plates==5760)
for split=0,40 do
    local head=press.advance(s,split,false)
    local tail=press.advance(head,40,false)
    assert(tail.plates==6 and tail.progress==0)
    assert(tail.ore+2*tail.plates==s.ore and tail.energy+tail.plates==s.energy)
end
local shop=prices.build(10,2,1,5)
assert(shop.quote(0,3)==70)
local n,cost=shop.maximum(0,69)
assert(n==2 and cost==30)
assert(shop.maximum(0,70)==3)
assert(shop.maximum(5,1000)==0)
assert(not pcall(shop.quote,4,2))
local rounded=prices.build(3,3,2,8)
assert(rounded.quote(0,3)==3+5+8)
for owned=0,8 do
    local sum=0
    for count=1,8-owned do
        sum+=rounded.quote(owned+count-1,1)
        assert(rounded.quote(owned,count)==sum)
        assert(rounded.maximum(owned,sum)==count)
    end
end
