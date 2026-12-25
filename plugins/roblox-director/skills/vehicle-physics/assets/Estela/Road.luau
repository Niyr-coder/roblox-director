--!strict
-- Magnitudes de simulación en studs, masa de Roblox, segundos y radianes.
local function finite(x:number):boolean
    return type(x)=="number" and x==x and math.abs(x)<math.huge
end
local function spring(m:number,g:number,sag:number,zeta:number):(number,number)
    assert(finite(m) and m>0 and finite(g) and g>0 and finite(sag) and sag>0)
    assert(finite(zeta) and zeta>=0)
    local k=m*g/sag
    return k,2*zeta*math.sqrt(k*m)
end
local function support(compression:number,separating:number,k:number,c:number,limit:number):number
    assert(finite(compression) and finite(separating) and finite(k) and finite(c) and finite(limit))
    assert(k>=0 and c>=0 and limit>=0)
    if compression<=0 then return 0 end
    return math.clamp(compression*k-separating*c,0,limit)
end
local function grip(long:number,side:number,load:number,mu:number):(number,number)
    assert(finite(long) and finite(side) and finite(load) and finite(mu) and load>=0 and mu>=0)
    local demand=math.sqrt(long*long+side*side)
    local factor=if demand>0 then math.min(1,load*mu/demand) else 0
    return long*factor,side*factor
end
-- Positivo significa giro a la derecha. Devuelve ángulo izquierdo y derecho.
local function steer(angle:number,base:number,track:number):(number,number)
    assert(finite(angle) and math.abs(angle)<math.pi/2 and finite(base) and base>0 and finite(track) and track>0)
    if math.abs(angle)<1e-6 then return 0,0 end
    local radius=base/math.tan(math.abs(angle))
    assert(radius>track/2,"steer_limit")
    local inner=math.atan(base/(radius-track/2))
    local outer=math.atan(base/(radius+track/2))
    if angle>0 then return outer,inner end
    return -inner,-outer
end
-- Valores de respuesta elegidos para una muestra arcade. No son especificaciones de Roblox.
local function tire(speed:number,lateral:number,gas:number,brake:number,share:number,load:number,mu:number):(number,number)
    assert(finite(speed) and finite(lateral) and finite(gas) and finite(brake) and finite(share))
    assert(math.abs(gas)<=1 and brake>=0 and brake<=1 and share>0)
    local reversing=speed*gas<0 and math.abs(speed)>1
    local stop=if reversing then math.max(brake,math.abs(gas)) else brake
    local target=if gas<0 then 24 else 80
    local drive=gas*42*math.clamp(1-math.max(0,speed*math.sign(gas))/target,0,1)
    if stop>0 then drive=-math.clamp(speed*8,-64*stop,64*stop) end
    return grip((drive-0.12*speed)*share,-lateral*7*share,load,mu)
end
return table.freeze({spring=spring,support=support,grip=grip,steer=steer,tire=tire})
