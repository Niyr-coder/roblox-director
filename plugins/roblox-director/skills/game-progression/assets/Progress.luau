-- Modelo puro. p es un perfil válido y normalizado por el servidor.
-- El llamante valida la procedencia, resuelve el derecho y persiste la transición.
local function integer(v)
    return type(v)=="number" and v>=0 and v<=9007199254740991 and v%1==0
end
local function award(p, generation, op, amount, thresholds)
    if not integer(generation) or generation~=p.generation then return nil,"stale" end
    if not integer(p.xp) or not integer(amount) or amount==0 or type(op)~="string" or #op==0 then return nil,"invalid" end
    if p.seen[op]~=nil then
        if p.seen[op]==amount then return p,"duplicate",{} end
        return nil,"conflict"
    end
    if not integer(p.xp+amount) then return nil,"overflow" end
    local previous=0
    local result=table.clone(p)
    result.seen=table.clone(p.seen)
    result.unlocked=table.clone(p.unlocked)
    result.xp+=amount
    result.seen[op]=amount
    local earned={}
    for i,target in ipairs(thresholds) do
        if not integer(target) or target<=previous then return nil,"invalidThreshold" end
        previous=target
        local level=i+1
        if result.xp>=target and not result.unlocked[level] then
            result.unlocked[level]=true
            table.insert(earned,level)
        end
    end
    return result,"candidate",earned
end
return award
