-- Una clave compartida pequeña. Todas las órdenes pasan por este reductor.
local Home=if script then require(script.Parent.Home) else require("./Home")
local Trade=if script then require(script.Parent.Trade) else require("./Trade")
local function id(v)
    return type(v)=="string" and #v<=64 and v:match("^[%w_%-]+$")~=nil
end
local function int(v)
    return type(v)=="number" and v>=0 and v<1e12 and v%1==0
end
local geometry={house=id,item=id,x=int,z=int,q=int}
local pair={trade=id,version=int}
local shape={place=geometry,move=geometry,store={house=id,item=id},undo={ref=id},
    offer={give=id,want=id},replace={trade=id,version=int,want=id},
    accept=pair,confirm=pair,cancel=pair,expire=pair}
local common={id=id,op=id,actor=id,rev=int}
local function command(c)
    if type(c)~="table" or not id(c.op) or not shape[c.op] then return false end
    local extra=shape[c.op]
    for k,f in pairs(common) do if not f(c[k]) then return false end end
    for k,f in pairs(extra) do if not f(c[k]) then return false end end
    for k in pairs(c) do if not common[k] and not extra[k] then return false end end
    return true
end
local function same(a,b)
    for k,v in pairs(a) do if b[k]~=v then return false end end
    for k,v in pairs(b) do if a[k]~=v then return false end end
    return true
end
local function apply(old,c,now)
    if not command(c) or not int(now) then return nil,"invalid" end
    if type(old)~="table" or old.schema~=1 or not int(old.rev) or not old.accounts[c.actor] then
        return nil,"scope"
    end
    local prior=old.receipts[c.id]
    if prior then
        if not same(prior.command,c) then return nil,"id_conflict" end
        return old,"replayed",prior
    end
    if old.rev~=c.rev then return nil,"stale" end
    if old.rev>=500 then return nil,"archive_required" end
    if old.clock and now<old.clock then return nil,"clock" end
    local s=table.clone(old)
    s.items=table.clone(old.items)
    s.trades=table.clone(old.trades)
    s.receipts=table.clone(old.receipts)
    local fn=if c.op=="place" or c.op=="move" or c.op=="store" or c.op=="undo"
        then Home.apply else Trade.apply
    if c.op=="expire" then
        local t=old.trades[c.trade]
        if not t or now<t.expires then return nil,"not_due" end
    end
    local result,why=fn(s,c,now)
    if not result then return nil,why end
    s.rev+=1
    s.clock=now
    local receipt={id=c.id,actor=c.actor,rev=s.rev,at=now,command=table.clone(c),
        phase=result.phase,trade=result.trade,version=result.version,change=result.change}
    if result.phase=="committed" then
        local t=s.trades[result.trade]
        receipt.movements={{item=t.give,from=t.a,to=t.b},{item=t.want,from=t.b,to=t.a}}
    end
    s.receipts[c.id]=receipt
    return s,"applied",receipt
end
return table.freeze({apply=apply,validCommand=command})
