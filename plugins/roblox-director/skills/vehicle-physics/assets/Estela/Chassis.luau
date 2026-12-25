-- Adaptador Roblox de servidor clásico. Perfil ilustrativo de cuatro apoyos.
local Road=require(script.Parent.Road)
local Motion=require(script.Parent.Motion)
local Chassis={}
local names={"FL","FR","RL","RR"}
local gripByMaterial={[Enum.Material.Ice]=0.18,[Enum.Material.Sand]=0.55,[Enum.Material.Grass]=0.65}
local rest,radius,sag=1.55,0.85,0.48
local function clear(legs)
    for _,leg in ipairs(legs) do leg.force.Force=Vector3.zero end
end
function Chassis.attach(model)
    local body=model.PrimaryPart
    assert(body and body:IsA("BasePart") and not body.Anchored)
    local anchors={}
    for i,name in ipairs(names) do
        local a=body:FindFirstChild(name)
        assert(a and a:IsA("Attachment"),name)
        anchors[i]=a
    end
    local legs={}
    for i,a in ipairs(anchors) do
        local f=Instance.new("VectorForce")
        f.Name="Support_"..names[i]
        f.Attachment0=a
        f.ApplyAtCenterOfMass=false
        f.RelativeTo=Enum.ActuatorRelativeTo.World
        f.Force=Vector3.zero
        f.Parent=body
        legs[i]={anchor=a,force=f}
    end
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances={model}
    params.IgnoreWater=true
    params.RespectCanCollide=true
    local angle=0
    local function exclude(character)
        params.FilterDescendantsInstances=if character then {model,character} else {model}
        angle=0
    end
    local function step(dt,gas,steer,brake)
        clear(legs)
        local mass=body.AssemblyMass
        local g=workspace.Gravity
        if not (mass>0 and mass<math.huge and g>0) then return end
        local share=mass/4
        local k,c=Road.spring(share,g,sag,0.82)
        local cf=body.CFrame
        local forward=cf.LookVector
        local speed=math.abs(body.AssemblyLinearVelocity:Dot(forward))
        local maxSteer=math.rad(31)/(1+speed/62)
        angle=Motion.damp(angle,steer*maxSteer,dt,0.13)
        local left,right=Road.steer(angle,6.2,4.2)
        local up=cf.UpVector
        if up.Y<0.3 then return end
        for i,leg in ipairs(legs) do
            local a=leg.anchor
            local hit=workspace:Raycast(a.WorldPosition,-up*(rest+radius),params)
            if not hit or hit.Normal:Dot(up)<0.62 or hit.Normal.Y<0.45 then continue end
            local floor=hit.Instance
            if floor~=workspace.Terrain and not floor.Anchored then continue end
            local normal=hit.Normal
            local delta=if i==1 then left elseif i==2 then right else 0
            local aimed=forward*math.cos(delta)+cf.RightVector*math.sin(delta)
            local tangent=aimed-normal*aimed:Dot(normal)
            if tangent.Magnitude<1e-5 then continue end
            local front=tangent.Unit
            local lateral=front:Cross(normal)
            local relative=body:GetVelocityAtPosition(hit.Position)
            if floor~=workspace.Terrain then
                relative-=floor:GetVelocityAtPosition(hit.Position)
            end
            local compression=math.clamp(rest+radius-hit.Distance,0,rest)
            local load=Road.support(compression,relative:Dot(normal),k,c,share*g*3.2)
            local long,side=Road.tire(relative:Dot(front),relative:Dot(lateral),
                gas,brake,share,load,gripByMaterial[hit.Material] or 0.95)
            leg.force.Force=normal*load+front*long+lateral*side
        end
    end
    local function destroy()
        clear(legs)
        for _,leg in ipairs(legs) do leg.force:Destroy() end
    end
    return {step=step,exclude=exclude,destroy=destroy}
end
return table.freeze(Chassis)
