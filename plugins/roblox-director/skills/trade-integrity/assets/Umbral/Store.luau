-- Solo servidor. El llamador inyecta almacén y clave permitida, nunca el cliente.
local Ledger=require(script.Parent.Ledger)
local function submit(store,key,player,request)
    if type(request)~="table" or request.actor~=nil or request.op=="expire" then
        return nil,"invalid"
    end
    local cmd=table.clone(request)
    cmd.actor=tostring(player.UserId)
    if not Ledger.validCommand(cmd) then return nil,"invalid" end
    local receipt,status
    local ok,value=pcall(function()
        return store:UpdateAsync(key,function(old,info)
            local updated,code,r=Ledger.apply(old,cmd,os.time())
            receipt,status=r,code
            if not updated or code=="replayed" then return nil end
            if not info then receipt,status=nil,"missing_key_info" return nil end
            return updated,info:GetUserIds(),info:GetMetadata()
        end)
    end)
    if not ok or not status or (status=="applied" and not value) then return nil,"uncertain" end
    if not receipt then return nil,status end
    -- Resumen para el solicitante. No expone el perfil ni todo el historial.
    return {id=receipt.id,rev=receipt.rev,trade=receipt.trade,
        phase=receipt.phase,version=receipt.version},status
end
return table.freeze({submit=submit})
