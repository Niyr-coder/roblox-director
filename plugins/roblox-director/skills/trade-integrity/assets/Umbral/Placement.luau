-- Proyección sobre un suelo local, sin remotos, pagos ni modificación del perfil.
local Grid=require(script.Parent.Grid)
local function candidate(anchor,unit,kind,q,worldPoint)
    assert(unit>0 and unit<1000)
    local w,d=Grid.size(kind,q)
    if not w then return nil end
    local localPoint=anchor:PointToObjectSpace(worldPoint)
    if localPoint.X<0 or localPoint.Z<0 then return nil end
    return {x=math.floor(localPoint.X/unit-w/2+0.5),
        z=math.floor(localPoint.Z/unit-d/2+0.5),q=q}
end
local function target(anchor,unit,kind,pos)
    assert(unit>0 and unit<1000)
    local x,z=Grid.center(kind,pos)
    return anchor*CFrame.new(x*unit,0,z*unit)*CFrame.Angles(0,pos.q*math.pi/2,0)
end
local function display(model,anchor,unit,kind,pos)
    -- Requiere pivote del modelo centrado en su base y frente uniforme.
    model:PivotTo(target(anchor,unit,kind,pos))
end
return table.freeze({candidate=candidate,target=target,display=display})
