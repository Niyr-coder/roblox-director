-- Cada borrador cerrado contiene exactamente dos bienes ganados. Solo el titular
-- reserva su propio bien. El invitado decide si quiere reservar el suyo al aceptar.
local function available(s,id,owner)
    local i=s.items[id]
    if not i or i.owner~=owner then return false,"owner" end
    if i.pos then return false,"store_first" end
    if i.lock then return false,"reserved" end
    if i.origin~="earned" then return false,"restricted" end
    return true
end
local function set(s,id,lock,owner)
    local item=table.clone(s.items[id])
    item.lock=lock
    if owner then item.owner=owner end
    item.ver+=1
    s.items[id]=item
end
local function valid(s,t)
    local x,y=s.items[t.give],s.items[t.want]
    return x and y and x.owner==t.a and y.owner==t.b and not x.pos and not y.pos
        and x.origin=="earned" and y.origin=="earned" and x.lock==t.id and y.lock==t.id
        and x.ver==t.vx and y.ver==t.vy
end
local function release(s,t)
    for _,id in ipairs({t.give,t.want}) do
        local item=s.items[id]
        if item and item.lock==t.id then set(s,id,nil) end
    end
end
local function apply(s,c,now)
    if c.op=="offer" then
        local y=s.items[c.want]
        if not y or y.owner==c.actor or not s.accounts[y.owner] then return nil,"partner" end
        local ok,why=available(s,c.give,c.actor)
        if not ok then return nil,why end
        ok,why=available(s,c.want,y.owner)
        if not ok then return nil,why end
        set(s,c.give,c.id)
        s.trades[c.id]={id=c.id,a=c.actor,b=y.owner,give=c.give,want=c.want,
            vx=s.items[c.give].ver,vy=y.ver,phase="offered",version=1,expires=now+120}
        return {trade=c.id,phase="offered",version=1},"ok"
    end
    local prev=s.trades[c.trade]
    if not prev or (c.actor~=prev.a and c.actor~=prev.b) then return nil,"participant" end
    if prev.phase~="offered" and prev.phase~="review" then return nil,"closed" end
    if c.version~=prev.version then return nil,"offer_version" end
    local t=table.clone(prev)
    if now>=t.expires then
        release(s,t)
        t.phase="expired"
    elseif c.op=="cancel" then
        release(s,t)
        t.phase="cancelled"
    elseif c.op=="replace" then
        if c.actor~=t.a then return nil,"initiator" end
        -- Cambiar lo solicitado obliga a renovar el consentimiento del otro jugador.
        if c.want==t.want then return nil,"unchanged" end
        local ok,why=available(s,c.want,t.b)
        if not ok then return nil,why end
        local x=s.items[t.give]
        if not x or x.owner~=t.a or x.lock~=t.id or x.ver~=t.vx or x.pos
            or x.origin~="earned" then return nil,"conflict" end
        if s.items[t.want] and s.items[t.want].lock==t.id then set(s,t.want,nil) end
        t.want=c.want
        t.vy=s.items[t.want].ver
        t.version+=1
        t.okA=nil
        t.okB=nil
        t.phase="offered"
    elseif c.op=="accept" then
        if c.actor~=t.b or t.phase~="offered" then return nil,"phase" end
        local ok,why=available(s,t.want,t.b)
        if not ok then return nil,why end
        if s.items[t.want].ver~=t.vy then return nil,"changed" end
        set(s,t.want,t.id)
        t.vy=s.items[t.want].ver
        if not valid(s,t) then return nil,"conflict" end
        t.phase="review"
    elseif c.op=="confirm" then
        if t.phase~="review" or not valid(s,t) then return nil,"phase" end
        local key=if c.actor==t.a then "okA" else "okB"
        if t[key] then return nil,"already_confirmed" end
        t[key]=true
        if t.okA and t.okB then
            set(s,t.give,nil,t.b)
            set(s,t.want,nil,t.a)
            t.phase="committed"
        end
    else return nil,"op" end
    s.trades[t.id]=t
    return {trade=t.id,phase=t.phase,version=t.version},"ok"
end
return table.freeze({apply=apply})
