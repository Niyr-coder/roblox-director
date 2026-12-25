local award=require("../assets/Progress")
local p={generation=2,xp=0,seen={},unlocked={}}
local thresholds={100,250,450,700}
local count=0
local function check(ok)
    assert(ok)
    count+=1
end
local function run(n) return award(p,2,"trip",n,thresholds) end
local a,status,levels=run(450)
check(status=="candidate" and a.xp==450)
check(#levels==3 and levels[1]==2 and levels[3]==4)
check(p.xp==0 and p.seen.trip==nil and p.unlocked[2]==nil)
local again,why,extra=award(a,2,"trip",450,thresholds)
check(why=="duplicate" and again.xp==450 and #extra==0)
check(award(a,2,"trip",451,thresholds)==nil)
check(award(a,1,"old",1,thresholds)==nil)
check(run(699).unlocked[5]==nil)
check(run(700).unlocked[5])
check(run(701).unlocked[5])
check(run(0)==nil)
check(run(-1)==nil)
check(run(0.5)==nil)
check(run(math.huge)==nil)
check(award(a,2,"x",250,{100,100})==nil)
check(award(a,2,"x",250,thresholds).unlocked[5])
check(award(a,2,"x",9007199254740991,thresholds)==nil)
print(count,"comprobaciones correctas")
