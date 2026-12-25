-- Adaptador cliente de intención normalizada. Conectar a acciones del proyecto.
local Players=game:GetService("Players")
local Run=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local function attach(model)
    assert(Run:IsClient())
    local player=Players.LocalPlayer
    local remote=model:FindFirstChild("Drive")
    assert(remote and remote:IsA("RemoteEvent"))
    local epoch=nil
    local seq,elapsed=0,0
    local gas,steer,brake=0,0,1
    local stopped=false
    local focused=true
    local connections={}
    local function reset()
        gas,steer,brake=0,0,1
    end
    local function session()
        local id=model:GetAttribute("DriverId")
        local nextEpoch=if id==player.UserId then model:GetAttribute("ControlEpoch") else nil
        if epoch~=nextEpoch then
            epoch=nextEpoch
            seq=0
            reset()
        end
    end
    local function set(g,s,b)
        if stopped or not focused or not epoch or UIS:GetFocusedTextBox() then return end
        gas,steer,brake=math.clamp(g,-1,1),math.clamp(s,-1,1),math.clamp(b,0,1)
    end
    local function destroy()
        if stopped then return end
        stopped=true
        for _,connection in ipairs(connections) do connection:Disconnect() end
        reset()
    end
    table.insert(connections,model:GetAttributeChangedSignal("DriverId"):Connect(session))
    table.insert(connections,model:GetAttributeChangedSignal("ControlEpoch"):Connect(session))
    table.insert(connections,UIS.WindowFocusReleased:Connect(function() focused=false reset() end))
    table.insert(connections,UIS.WindowFocused:Connect(function() focused=true reset() end))
    table.insert(connections,UIS.TextBoxFocused:Connect(reset))
    table.insert(connections,model.Destroying:Connect(destroy))
    table.insert(connections,Run.Heartbeat:Connect(function(dt)
        if stopped then return end
        if not model:IsDescendantOf(workspace) or remote.Parent~=model then destroy() return end
        elapsed+=dt
        if not epoch or elapsed<0.05 then return end
        elapsed=0
        seq+=1
        remote:FireServer(epoch,seq,gas,steer,brake)
    end))
    session()
    return table.freeze({set=set,reset=reset,destroy=destroy})
end
return table.freeze({attach=attach})
