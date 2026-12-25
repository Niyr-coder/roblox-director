-- ModuleScript. Iniciar una vez por modelo autorizado. No hay autoarranque.
local Players=game:GetService("Players")
local Run=game:GetService("RunService")
local Pilot=require(script.Parent.Pilot)
local Chassis=require(script.Parent.Chassis)
local active={}
local function attach(model)
    assert(Run:IsServer() and model:IsDescendantOf(workspace) and not active[model])
    local body=model.PrimaryPart
    local seat=model:FindFirstChild("Driver")
    local remote=model:FindFirstChild("Drive")
    assert(body and seat and seat:IsA("Seat") and remote and remote:IsA("RemoteEvent"))
    assert(body:CanSetNetworkOwnership())
    local controller=Chassis.attach(model)
    local connections={}
    local stopped=false
    local epoch=model:GetAttribute("ControlEpoch") or 0
    local state=nil
    local current=nil
    local function clear()
        if stopped then return end
        stopped=true
        for _,connection in ipairs(connections) do connection:Disconnect() end
        state=nil
        current=nil
        active[model]=nil
        if model.Parent then model:SetAttribute("DriverId",nil) end
        controller.destroy()
        if body.Parent and body:CanSetNetworkOwnership() then body:SetNetworkOwnershipAuto() end
    end
    local function occupied()
        if stopped then return end
        state=nil
        current=nil
        epoch+=1
        model:SetAttribute("DriverId",nil)
        model:SetAttribute("ControlEpoch",epoch)
        local h=seat.Occupant
        local char=h and h.Parent
        controller.exclude(char)
        if not body:CanSetNetworkOwnership() then clear() return end
        body:SetNetworkOwner(nil)
        if not char or h.Health<=0 then return end
        local player=Players:GetPlayerFromCharacter(char)
        if not player or player.Character~=char then return end
        state=Pilot.start(player.UserId,epoch)
        current=h
        model:SetAttribute("DriverId",player.UserId)
    end
    active[model]=true
    table.insert(connections,seat:GetPropertyChangedSignal("Occupant"):Connect(occupied))
    table.insert(connections,remote.OnServerEvent:Connect(function(player,generation,seq,gas,steer,brake)
        if stopped or not state or not current or current.Health<=0 or seat.Occupant~=current
            or current.Parent~=player.Character then return end
        state=Pilot.accept(state,player.UserId,generation,seq,gas,steer,brake,time())
    end))
    table.insert(connections,Run.PreSimulation:Connect(function(dt)
        if stopped then return end
        if not model:IsDescendantOf(workspace) or body.Parent~=model or seat.Parent~=model then
            clear()
            return
        end
        if state and (not current or seat.Occupant~=current or current.Health<=0
            or not current.Parent or not Players:GetPlayerFromCharacter(current.Parent)) then
            state=nil
            model:SetAttribute("DriverId",nil)
        end
        local gas,steer,brake=Pilot.read(state,time())
        local ok,why=pcall(controller.step,dt,gas,steer,brake)
        if not ok then
            clear()
            warn("Estela: controlador retirado",why)
        end
    end))
    table.insert(connections,model.Destroying:Connect(clear))
    occupied()
    return clear
end
return table.freeze({attach=attach})
