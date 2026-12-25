-- Session-only reference. Equip one pre-owned companion, never grant purchases.
local Players = game:GetService("Players")
local Equipment = require(script.Parent.Equipment)
local Services = require(script.Parent.Services)
local remote = game.ReplicatedStorage:WaitForChild("Bridge")
local sessions = {}
local function connect(p)
    if sessions[p] then return end
    sessions[p] = {data = Equipment.new({["bruma-01"] = true}), credit = 5, time = os.clock()}
end
local function disconnect(p) sessions[p] = nil end
local function receive(p,version,life,verb,seq,base,item)
    local session = sessions[p]
    if not session then return end
    local now = os.clock()
    session.credit = math.min(5,session.credit+math.max(0,now-session.time)*3)
    session.time = now
    if session.credit < 1 then return end
    session.credit -= 1
    if version ~= 1 or life ~= p.Character or not p.Character then return end
    local hum = p.Character:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end
    local snapshot,changed
    if verb == "read" then
        snapshot = Equipment.snapshot(session.data,"ready")
    elseif verb == "set" then
        snapshot,changed = Equipment.apply(session.data,seq,base,item)
    else
        return
    end
    if changed then
        -- Presentation mirror only. Never read this attribute to authorize an action.
        p:SetAttribute("BridgeCompanion",snapshot.equipped)
    end
    remote:FireClient(p,1,life,snapshot)
end
local stop = Services.start({
    Sessions = {needs={},start=function()
        local add = Players.PlayerAdded:Connect(connect)
        local remove = Players.PlayerRemoving:Connect(disconnect)
        for _,p in Players:GetPlayers() do connect(p) end
        return function()
            add:Disconnect()
            remove:Disconnect()
            table.clear(sessions)
        end
    end},
    Endpoint = {needs={"Sessions"},start=function()
        local c = remote.OnServerEvent:Connect(receive)
        return function() c:Disconnect() end
    end},
})
script.Destroying:Connect(stop)
