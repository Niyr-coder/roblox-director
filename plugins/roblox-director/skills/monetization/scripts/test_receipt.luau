local apply=require("../assets/Receipt")
local p={user=7,tickets=0,seen={}}
local catalog={[42]=3,[43]=2}
local function receipt(id,product,user)
    return {PlayerId=user or 7,ProductId=product or 42,PurchaseId=id}
end
local n=0
local function check(x)
    assert(x)
    n+=1
end
local r=receipt("alpha")
local a,status=apply(p,r,catalog)
check(status=="candidate")
check(a.tickets==3)
check(p.tickets==0 and p.seen.alpha==nil)
local retry=apply(p,r,catalog) -- caída antes de guardar
check(retry.tickets==3)
local again,why=apply(retry,r,catalog) -- caída después de guardar
check(why=="duplicate" and again.tickets==3)
check(apply(again,r,{})==again)
check(apply(a,receipt("alpha",43),catalog)==nil)
check(apply(a,receipt("beta"),catalog).tickets==6)
check(apply(a,receipt("a",42,8),catalog)==nil)
check(apply(nil,r,catalog)==nil)
check(apply(a,receipt("b",99),catalog)==nil)
check(apply(a,receipt(""),catalog)==nil)
check(apply(a,receipt("c"),{[42]=-1})==nil)
check(apply(a,receipt("c"),{[42]=1.5})==nil)
check(apply(a,receipt("c"),{[42]=math.huge})==nil)
local b=apply(p,receipt("b",43),catalog)
check(apply(b,r,catalog).tickets==apply(a,receipt("b",43),catalog).tickets)
local full=table.clone(p)
full.tickets=9007199254740991
check(apply(full,r,catalog)==nil)
for i=1,100 do a=apply(a,r,catalog) end
check(a.tickets==3)
print(n,"comprobaciones correctas")
