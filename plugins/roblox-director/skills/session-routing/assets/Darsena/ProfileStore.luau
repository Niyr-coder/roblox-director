-- ModuleScript de servidor. Inyectar DataStore existente solo si comparte este contrato.
-- No inicializa perfiles ni crea otra ruta de guardado.
local Transfer = require(script.Parent.Transfer)

local function commit(store, command)
    local cmd=table.clone(command)
    local uid=cmd.user
    if type(uid)~="number" or uid<=0 or uid>=1e11 or uid%1~=0 then return nil,"invalid_user" end
    local status, replay
    local ok, result=pcall(function()
        return store:UpdateAsync("user_"..tostring(uid),function(old,info)
            replay=nil
            local nextProfile,why=Transfer.apply(old,cmd)
            status=why
            if why=="replayed" then
                replay=old
                return nil
            end
            if not nextProfile then return nil end
            if not info then status="missing_key_info" return nil end
            return nextProfile,info:GetUserIds(),info:GetMetadata()
        end)
    end)
    if not ok then return nil,"uncertain" end
    if status=="replayed" then return replay,status end
    if status=="applied" and not result then return nil,"uncertain" end
    return result,status or "unknown"
end
return table.freeze({commit=commit})
