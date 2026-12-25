--!strict
-- Optional pure planar motor. The caller supplies world-space input, ground state
-- and supporting surface speed. Not wired to Humanoid or default controls.
local Motion = require("./Motion")
local L = {}
export type State = {x: number, z: number, jump: Motion.Jump}
export type Frame = {x: number,z: number,now: number,dt: number,enabled: boolean,
    grounded: boolean,pressed: boolean,sprint: boolean,platformX: number,platformZ: number}
export type Config = {dead: number,walk: number,run: number,accel: number,
    brake: number,air: number,grace: number,buffer: number}
function L.new(): State
    return {x=0,z=0,jump=Motion.new()}
end
function L.step(s: State, f: Frame, config: Config): (number,number,boolean)
    local x,z = Motion.axis(f.x,f.z,config.dead)
    local speed = if not f.enabled then 0 elseif f.sprint then config.run else config.walk
    local dx,dz = x*speed-s.x,z*speed-s.z
    local dist = math.sqrt(dx*dx+dz*dz)
    local rate = if not f.grounded then config.air elseif speed==0 or (x==0 and z==0) then config.brake else config.accel
    local ratio = if dist>0 then Motion.approach(0,dist,rate,f.dt)/dist else 0
    s.x += dx*ratio
    s.z += dz*ratio
    local jump = Motion.jump(s.jump,f.now,f.grounded,f.pressed,f.enabled,config.grace,config.buffer)
    return s.x+(if f.grounded then f.platformX else 0),s.z+(if f.grounded then f.platformZ else 0),jump
end
return L
