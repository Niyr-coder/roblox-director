-- Reglas de decisión puras. El coordinador durable y los dos perfiles son externos.
local function new(id,a,b,expires)
    assert(type(id)=="string" and #id>0 and a~=b and type(a)=="string" and type(b)=="string")
    assert(type(expires)=="number" and expires>0 and expires%1==0)
    return {id=id,a=a,b=b,expires=expires,rev=0,phase="pending",prepared={},done={}}
end
local function step(s,event,now)
    if event.id~=s.id or event.rev~=s.rev then return nil,"stale" end
    if type(now)~="number" or now<0 or now%1~=0 then return nil,"clock" end
    local actor=event.actor
    local member=actor==s.a or actor==s.b
    local nextState=table.clone(s)
    if event.kind=="prepare" then
        if not member or s.phase~="pending" or now>=s.expires then return nil,"not_preparing" end
        if type(event.token)~="string" or #event.token==0 then return nil,"missing_token" end
        if s.prepared[actor] then
            if s.prepared[actor]==event.token then return s,"duplicate" end
            return nil,"token_conflict"
        end
        nextState.prepared=table.clone(s.prepared)
        nextState.prepared[actor]=event.token
    elseif event.kind=="commit" or event.kind=="abort" then
        if s.phase~="pending" then return nil,"final" end
        if event.kind=="commit" and (now>=s.expires or not s.prepared[s.a]
            or not s.prepared[s.b]) then return nil,"not_ready" end
        nextState.phase=event.kind
    elseif event.kind=="ack" then
        if not member or s.phase=="pending" or event.decision~=s.phase then return nil,"decision" end
        if s.done[actor] then return s,"duplicate" end
        nextState.done=table.clone(s.done)
        nextState.done[actor]=true
        nextState.complete=nextState.done[s.a]==true and nextState.done[s.b]==true
    else return nil,"kind" end
    nextState.rev+=1
    return nextState,"applied"
end
return table.freeze({new=new,step=step})
