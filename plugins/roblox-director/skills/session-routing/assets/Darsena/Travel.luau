-- Adaptador explícito, solo servidor. No inicia viajes al importarlo.
-- El coordinador debe custodiar la asignación y la revisión de origen.
local Players=game:GetService("Players")
local Http=game:GetService("HttpService")
local Teleports=game:GetService("TeleportService")
local Store=require(script.Parent.ProfileStore)

local function intent(placeId)
    assert(type(placeId)=="number" and placeId>0 and placeId%1==0)
    return table.freeze({place=placeId,route=Http:GenerateGUID(false),
        ticket=Http:GenerateGUID(false),deadline=os.time()+120})
end

local function seal(store,player,rev,epoch,trip)
    if game.JobId=="" or player.Parent~=Players then return nil,"context" end
    return Store.commit(store,{op="seal",user=player.UserId,worker=game.JobId,
        rev=rev,epoch=epoch,now=os.time(),ticket=trip.ticket,place=trip.place,
        route=trip.route,deadline=trip.deadline})
end

local function dispatch(trip,profiles)
    if game.JobId=="" or os.time()>=trip.deadline then return false,"expired" end
    local localPlayers,seen={},{}
    for _,p in ipairs(profiles) do
        local t=p.trip
        if p.phase~="transit" or p.owner~=game.JobId or not t or t.ticket~=trip.ticket
            or t.place~=trip.place or t.route~=trip.route or t.deadline~=trip.deadline
            or seen[p.user] then return false,"unsealed" end
        local player=Players:GetPlayerByUserId(p.user)
        if not player then return false,"absent" end
        seen[p.user]=true
        table.insert(localPlayers,player)
    end
    if #localPlayers==0 or #localPlayers>50 then return false,"size" end
    local ok=pcall(function()
        local options=Instance.new("TeleportOptions")
        options.ReservedServerId=trip.route
        options:SetTeleportData({ticket=trip.ticket})
        Teleports:TeleportAsync(trip.place,localPlayers,options)
    end)
    return ok, if ok then "initiated" else "uncertain"
end

-- 'entry' proviene del coordinador confiable, nunca del cliente ni de TeleportData.
local function claim(store,player,entry)
    if player.Parent~=Players or game.JobId=="" or game.PrivateServerId==""
        or game.PrivateServerOwnerId~=0 or player.UserId~=entry.user
        or game.PlaceId~=entry.place or game.PrivateServerId~=entry.route then
        return nil,"destination"
    end
    local data=player:GetJoinData()
    if data.SourceGameId~=game.GameId or data.SourcePlaceId~=entry.origin
        or type(data.TeleportData)~="table" or data.TeleportData.ticket~=entry.ticket then
        return nil,"source"
    end
    return Store.commit(store,{op="claim",worker=game.JobId,user=player.UserId,
        epoch=entry.epoch,rev=entry.rev,now=os.time(),place=game.PlaceId,
        route=game.PrivateServerId,ticket=entry.ticket})
end

local function recover(store,player,entry)
    if player.Parent~=Players or game.JobId=="" or game.PlaceId~=entry.origin
        or player.UserId~=entry.user then return nil,"origin" end
    return Store.commit(store,{op="recover",worker=game.JobId,user=player.UserId,
        epoch=entry.epoch,rev=entry.rev,now=os.time(),ticket=entry.ticket})
end
return table.freeze({intent=intent,seal=seal,dispatch=dispatch,claim=claim,recover=recover})
