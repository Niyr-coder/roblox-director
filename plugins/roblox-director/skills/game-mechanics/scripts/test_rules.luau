local r=require("../assets/Rules")
local total=0
local function check(ok)
    total+=1
    assert(ok,"case "..total)
end
local jump=r.jump(100,120)
check(not jump(0,"land"))
check(not jump(20,"leave"))
check(jump(120,"press"))
check(not jump(121,"tick"))
check(not jump(400,"land"))
check(jump(401,"press"))
check(not jump(402,"land"))
check(not jump(450,"leave"))
check(not jump(600,"press"))
check(jump(720,"land"))
check(not jump(721,"tick"))
check(not jump(750,"leave"))
check(not jump(900,"press"))
check(not jump(1021,"land"))
check(not pcall(jump,990,"tick"))
jump(1100,"reset")
jump(1200,"land")
jump(1210,"leave")
check(not jump(1311,"press"))
jump(1312,"reset")
check(not jump(1313,"land"))
check(not pcall(r.jump,-1,0))

local b=r.bridge(1)
local ticket
local function step(now,a,op,expected,left)
    local result,n,v=b(now,a,op,ticket)
    if v then ticket=v end
    check(result==expected and n==left)
end
step(0,"A","reserve","reserved",1)
step(1,"B","reserve","busy",1)
step(2,"B","commit","denied",1)
step(3,"A","cancel","released",1)
step(9,"A","reserve","reserved",1)
check(b(10,"A","commit",1)=="denied")
check(b(11,"A","cancel",1)=="denied")
step(1900,"A","reserve","reserved",1)
step(2009,"A","commit","denied",1)
step(2010,"B","reserve","reserved",1)
step(2011,"B","commit","committed",0)
step(2011,"B","commit","built",0)
step(2012,"A","reserve","built",0)
check(r.bridge(0)(0,"A","reserve")=="empty")

local missed=0
for i=1,10 do
    local win,n=r.drop(missed,.1,10,.9)
    check(win==(i==10) and n==i%10)
    missed=n
end
check(r.drop(0,.1,10,.09))
check(not r.drop(0,.1,10,.1))
check(r.drop(0,0,1,.99))
check(not pcall(r.drop,10,.1,10,.8))
print(total,"checks OK")
