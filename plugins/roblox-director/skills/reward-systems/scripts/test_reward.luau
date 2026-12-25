local reward=require("../assets/Reward")
local n=0
local function check(ok) assert(ok) n+=1 end
local freq={0,0,0}
for i=1,100 do
    local v=reward.pick({70,25,5},i)
    freq[v]+=1
    check(v==(if i<=70 then 1 elseif i<=95 then 2 else 3))
end
check(freq[1]==70 and freq[2]==25 and freq[3]==5)
check(reward.pick({0,4,0},1)==2)
check(reward.pick({0,0},1)==nil)
check(reward.pick({2,-1},1)==nil)
check(reward.pick({2,1.5},1)==nil)
check(reward.pick({1,2},0)==nil)
check(reward.pick({1,2},4)==nil)
check(reward.pick({[2]=1},1)==nil)
local p={version=1,items={},history={},misses=0,revision=0}
local start=p
for i=1,19 do
    p=reward.apply(p,"run"..i,i-1,1)
    check(p.misses==i)
end
check(start.items[1]==nil and start.history.run1==nil)
local before=p
local current,status,id=reward.apply(before,"run20",19,1)
check(status=="candidate" and id==3 and current.items[3]==1 and current.misses==0)
local again,why,v=reward.apply(current,"run20",19,99)
check(again==current and why=="duplicate" and v==3 and again.items[3]==1)
check(reward.apply(current,"run21",19,1)==nil)
check(reward.apply(current,"run21",20,0)==nil)
check(reward.apply(current,"run21",20,1).misses==1)
check(reward.apply(start,"early",0,96).misses==0)
local retry=reward.apply(before,"run20",19,1)
check(retry.items[3]==1 and retry.revision==20)
print(n,"comprobaciones correctas")
