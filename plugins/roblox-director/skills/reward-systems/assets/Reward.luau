-- Modelo puro de botín gratuito, sin compras. Nunca aceptar la tirada de un cliente.
-- Perfil normalizado de un único jugador. revision y op provienen del servidor.
local module={}
local function int(n)
    return type(n)=="number" and n>=0 and n<=2147483647 and n%1==0
end
function module.pick(weights,ticket)
    if type(weights)~="table" or not int(ticket) or ticket==0 then return nil end
    local total=0
    local choice=nil
    local count=0
    for key,weight in pairs(weights) do
        if not int(key) or key<1 or not int(weight) then return nil end
        count+=1
    end
    for index=1,count do
        if weights[index]==nil then return nil end
        total+=weights[index]
        if not int(total) then return nil end
        if choice==nil and total>=ticket then choice=index end
    end
    return choice
end

-- Tabla v1, mismo conjunto y garantía para esta fuente gratuita.
-- 1 = concha, 2 = ancla, 3 = farol. El farol reinicia el contador.
function module.apply(profile,op,revision,ticket)
    if type(op)~="string" or #op==0 or profile.version~=1 then return nil,"invalid" end
    local prior=profile.history[op]
    if prior~=nil then return profile,"duplicate",prior end
    if not int(revision) or revision~=profile.revision or not int(revision+1) then return nil,"stale" end
    if not int(profile.misses) or profile.misses>=20 then return nil,"invalid" end
    local item=module.pick({70,25,5},ticket)
    if not item then return nil,"invalid" end
    if profile.misses==19 then item=3 end
    local count=profile.items[item] or 0
    if not int(count) or not int(count+1) then return nil,"invalid" end
    local nextState=table.clone(profile)
    nextState.items=table.clone(profile.items)
    nextState.history=table.clone(profile.history)
    nextState.items[item]=count+1
    nextState.history[op]=item
    nextState.misses=if item==3 then 0 else profile.misses+1
    nextState.revision+=1
    return nextState,"candidate",item
end
return module
