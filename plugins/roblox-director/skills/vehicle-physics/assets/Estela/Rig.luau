-- Ejemplo para servidor. No crea nada por require. Devuelve un modelo sin Parent.
local function build(name,frame)
    local model=Instance.new("Model")
    model.Name=name
    local body=Instance.new("Part")
    body.Name="Chassis"
    body.Size=Vector3.new(5.4,1.2,9)
    body.Color=Color3.fromRGB(19,107,118)
    body.CustomPhysicalProperties=PhysicalProperties.new(1,0.3,0.05)
    body.CFrame=frame
    body.Parent=model
    model.PrimaryPart=body
    local function join(part,offset)
        part.CFrame=frame*offset
        part.Massless=true
        part.Parent=model
        local weld=Instance.new("WeldConstraint")
        weld.Part0=body
        weld.Part1=part
        weld.Parent=part
    end
    local seat=Instance.new("Seat")
    seat.Name="Driver"
    seat.Size=Vector3.new(2,0.5,2)
    join(seat,CFrame.new(0,0.85,0.4))
    local nose=Instance.new("Part")
    nose.Name="Front"
    nose.Size=Vector3.new(4.8,0.2,0.5)
    nose.CanCollide=false
    nose.Color=Color3.fromRGB(255,178,55)
    join(nose,CFrame.new(0,0.7,-4))
    for id,pos in pairs({FL=Vector3.new(-2.1,0,-3.1),FR=Vector3.new(2.1,0,-3.1),
        RL=Vector3.new(-2.1,0,3.1),RR=Vector3.new(2.1,0,3.1)}) do
        local a=Instance.new("Attachment")
        a.Name=id
        a.Position=pos
        a.Parent=body
    end
    local channel=Instance.new("RemoteEvent")
    channel.Name="Drive"
    channel.Parent=model
    return model
end
return table.freeze({build=build})
