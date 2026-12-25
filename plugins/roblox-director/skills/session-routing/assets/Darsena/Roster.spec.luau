local ro=require("./Roster")
local a={ticket="a",users={1,2}}
local b={ticket="b",users={3,4}}
local c={ticket="c",users={5}}
local chosen,waiting=ro.selectGroups({a,b,c},3)
assert(#chosen==2 and chosen[1]==a and chosen[2]==c and waiting[1]==b)
assert(not pcall(ro.selectGroups,{a,{ticket="x",users={2}}},4))
assert(not pcall(ro.selectGroups,{a,a},4))
local ready={[1]=true,[2]=true,[99]=true}
assert(ro.status({1,2,3},ready,2,9,10)=="waiting")
assert(ro.status({1,2,3},ready,2,10,10)=="reduced")
assert(ro.status({1,2,3},ready,3,11,10)=="return")
ready[3]=true
assert(ro.status({1,2,3},ready,3,8,10)=="full")
