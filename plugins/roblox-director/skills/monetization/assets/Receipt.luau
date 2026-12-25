-- Modelo puro para un único perfil. El llamante verifica la persistencia
-- antes de responder a Roblox. Nunca tomar el recibo ni el catálogo del cliente.
local function valid(x)
    return type(x)=="number" and x>=0 and x<=9007199254740991 and x%1==0
end
return function(profile, receipt, catalog)
    if type(profile)~="table" or type(profile.seen)~="table" or not valid(profile.tickets)
        or type(receipt)~="table" or not valid(receipt.PlayerId) or receipt.PlayerId~=profile.user
        or not valid(receipt.ProductId) or type(receipt.PurchaseId)~="string" or receipt.PurchaseId==""
    then return nil,"invalid" end
    local id=receipt.PurchaseId
    local prior=profile.seen[id]
    if prior~=nil then
        if prior==receipt.ProductId then return profile,"duplicate" end
        return nil,"conflict"
    end
    if type(catalog)~="table" then return nil,"pending" end
    local amount=catalog[receipt.ProductId]
    if not valid(amount) or amount==0 or not valid(profile.tickets+amount) then
        return nil,"pending"
    end
    local nextProfile=table.clone(profile)
    nextProfile.seen=table.clone(profile.seen)
    nextProfile.seen[id]=receipt.ProductId
    nextProfile.tickets+=amount
    return nextProfile,"candidate"
end
