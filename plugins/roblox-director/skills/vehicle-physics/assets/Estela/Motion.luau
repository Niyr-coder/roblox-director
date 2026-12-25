--!strict
-- Funciones independientes. Cada modo requiere su propio integrador y rig.
local function finite(n:number):boolean
    return type(n)=="number" and n==n and math.abs(n)<math.huge
end
local function lean(speed:number,curvature:number,g:number,limit:number):number
    assert(finite(speed) and finite(curvature) and finite(g) and g>0 and finite(limit) and limit>=0)
    return math.clamp(math.atan(speed*speed*curvature/g),-limit,limit)
end
-- Muestra vertical para un volumen prismático parcial en agua personalizada.
local function buoyancy(depth:number,height:number,volume:number,rho:number,g:number,vertical:number,damping:number):number
    assert(finite(depth) and finite(height) and height>0 and finite(volume) and volume>=0)
    assert(finite(rho) and rho>=0 and finite(g) and g>0 and finite(vertical) and finite(damping) and damping>=0)
    local fraction=math.clamp(depth/height,0,1)
    return math.max(0,(rho*volume*g-damping*vertical)*fraction)
end
-- Fuerzas escalares. Se aplican perpendiculares y opuestas al flujo relativo respectivamente.
local function wing(airspeed:number,rho:number,area:number,cl:number,cd:number):(number,number)
    assert(finite(airspeed) and airspeed>=0 and finite(rho) and rho>=0 and finite(area) and area>=0)
    assert(finite(cl) and finite(cd) and cd>=0)
    local qa=0.5*rho*airspeed*airspeed*area
    return qa*cl,qa*cd
end
local function hover(mass:number,g:number,tilt:number,cap:number):(number,boolean)
    assert(finite(mass) and mass>0 and finite(g) and g>0 and finite(tilt) and math.abs(tilt)<=math.pi)
    assert(finite(cap) and cap>=0)
    local up=math.cos(tilt)
    if up<=1e-6 then return 0,false end
    local needed=mass*g/up
    return math.min(needed,cap),needed<=cap
end
local function damp(current:number,target:number,dt:number,tau:number):number
    assert(finite(current) and finite(target) and finite(dt) and dt>=0 and finite(tau) and tau>0)
    return current+(target-current)*(1-math.exp(-dt/tau))
end
return table.freeze({lean=lean,buoyancy=buoyancy,wing=wing,hover=hover,damp=damp})
