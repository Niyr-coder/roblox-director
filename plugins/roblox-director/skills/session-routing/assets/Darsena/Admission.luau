-- Registro temporal inyectado (MemoryStoreHashMap). Un registro por ticket.
-- Actualización condicional por clave. Este índice no es el perfil persistente.
local function register(map,trip,entries,minimum)
    assert(#entries>=1 and #entries<=50 and minimum>=1 and minimum<=#entries and minimum%1==0)
    local roster={}
    for _,entry in ipairs(entries) do
        assert(entry.ticket==trip.ticket and entry.place==trip.place and entry.route==trip.route)
        local id=tostring(entry.user)
        assert(not roster[id])
        roster[id]=table.clone(entry)
    end
    local record={ticket=trip.ticket,route=trip.route,place=trip.place,deadline=trip.deadline,
        roster=roster,minimum=minimum,arrived={},ready={},version=1,phase="boarding"}
    local ok,r=pcall(function()
        return map:UpdateAsync(trip.ticket,function(old)
            if old~=nil then return nil end
            return record
        end,900)
    end)
    if not ok then return nil,"uncertain" end
    if not r then return nil,"occupied" end
    return r,"registered"
end

-- Reservar un proceso para este ticket antes de reclamar el perfil.
-- Confirmar ready solo después de claim y de preparar el estado del jugador.
local function mark(map,ticket,uid,stage)
    if game.JobId=="" or game.PrivateServerId=="" or game.PrivateServerOwnerId~=0 then
        return nil,"context"
    end
    local id=tostring(uid)
    if stage~="arriving" and stage~="ready" then return nil,"stage" end
    local ok,r=pcall(function()
        return map:UpdateAsync(ticket,function(old)
            if not old or old.ticket~=ticket or not old.roster[id] or old.phase~="boarding"
                or old.place~=game.PlaceId or old.route~=game.PrivateServerId
                or os.time()>=old.deadline or (old.job and old.job~=game.JobId) then return nil end
            if stage=="ready" and not old.arrived[id] then return nil end
            if (stage=="ready" and old.ready[id]) or (stage=="arriving" and old.arrived[id]) then
                return old
            end
            local new=table.clone(old)
            new.job=game.JobId
            new.version+=1
            if stage=="ready" then
                new.ready=table.clone(old.ready)
                new.ready[id]=true
            else
                new.arrived=table.clone(old.arrived)
                new.arrived[id]=true
            end
            return new
        end,900)
    end)
    if not ok then return nil,"uncertain" end
    if not r then return nil,"denied" end
    return r,"recorded"
end
return table.freeze({register=register,mark=mark})
