--!strict
-- El llamador autorizado deriva los IDs reales. No aceptar comandos de cliente.
local Press = if script then require(script.Parent.Press) else require("./Press")
local function textId(x:any):boolean
    return type(x)=="string" and #x>0 and #x<=128 and x:match("%S")~=nil
end
local function valid(x:any):boolean
    return type(x)=="number" and x>=0 and x<1e11 and x%1==0
end
local function apply(p:any,c:any):(any,string)
    if type(p)~="table" or p.schema~=1 or not valid(p.rev) or not valid(p.epoch)
        or not textId(p.owner) or type(p.stock)~="table" or not valid(p.user) or p.user==0
        or p.rev>=1e11-1 or p.epoch>=1e11-1 then return nil,"profile" end
    if type(c)~="table" or c.user~=p.user or not textId(c.worker) or not valid(c.now)
        or not valid(c.rev) or not valid(c.epoch) then return nil,"command" end
    local op=c.op
    local ticket=c.ticket
    if op~="settle" and not textId(ticket) then return nil,"ticket" end
    -- Una repetición de adquisición no debe liquidar un intervalo adicional.
    if (op=="claim" or op=="recover") and p.phase=="active" and p.last==ticket
        and p.owner==c.worker and p.lastOp==op and p.epoch==c.epoch+1
        and p.lastRev==c.rev and p.lastPlace==c.place and p.lastRoute==c.route then
        return p,"replayed"
    end
    if c.rev~=p.rev or c.epoch~=p.epoch then return nil,"stale" end
    local out=table.clone(p)
    local absent=false
    if op=="settle" or op=="seal" then
        if p.phase~="active" or p.owner~=c.worker then return nil,"writer" end
        if op=="seal" then
            if ticket==p.last or not valid(c.place) or c.place<1 or not textId(c.route)
                or not valid(c.deadline) or c.deadline<=c.now or c.deadline-c.now>300 then
                return nil,"reservation"
            end
            out.phase="transit"
            out.trip={ticket=ticket,place=c.place,route=c.route,deadline=c.deadline}
        end
    elseif op=="claim" or op=="recover" then
        local t=p.trip
        if p.phase~="transit" or type(t)~="table" or not valid(t.deadline)
            or not textId(t.route) or not valid(t.place) or t.ticket~=ticket then return nil,"trip" end
        if op=="claim" then
            if c.now>=t.deadline or c.place~=t.place or c.route~=t.route then return nil,"destination" end
        elseif c.now<t.deadline or c.place~=nil or c.route~=nil then
            return nil,"too_early"
        end
        absent=true
        out.phase="active"
        out.epoch+=1
        out.owner=c.worker
        out.trip=nil
        out.last=ticket
        out.lastOp=op
        out.lastPlace=c.place
        out.lastRoute=c.route
        out.lastRev=c.rev
    else
        return nil,"unknown"
    end
    local stock,status=Press.advance(p.stock,c.now,absent)
    if not stock then return nil,status end
    out.stock=stock
    out.rev+=1
    return out,"applied"
end
return table.freeze({apply=apply})
