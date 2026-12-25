--!strict
-- Model for a custom motor. Inputs use seconds, studs and studs/s.
local Motion = {}
export type Jump = {ground: boolean, armed: boolean, leftAt: number, pressedAt: number}
function Motion.new(): Jump
    return {ground = false, armed = false, leftAt = -math.huge, pressedAt = -math.huge}
end
function Motion.axis(x: number, y: number, deadzone: number): (number, number)
    assert(deadzone >= 0 and deadzone < 1)
    local magnitude = math.sqrt(x*x + y*y)
    if magnitude <= deadzone then return 0,0 end
    local ratio = (math.min(1,magnitude)-deadzone) / ((1-deadzone)*magnitude)
    return x*ratio,y*ratio
end
function Motion.approach(speed: number, goal: number, acceleration: number, dt: number): number
    assert(dt >= 0 and acceleration >= 0)
    local limit = acceleration * dt
    return speed + math.clamp(goal-speed,-limit,limit)
end
function Motion.jump(s: Jump, now: number, grounded: boolean, pressed: boolean,
    enabled: boolean, grace: number, buffer: number): boolean
    if grounded and not s.ground then s.armed = true end
    if not grounded and s.ground then s.leftAt = now end
    s.ground = grounded
    if not enabled then
        s.pressedAt = -math.huge
        if not grounded then s.armed = false end
        return false
    end
    if pressed then s.pressedAt = now end
    if s.armed and (grounded or now-s.leftAt <= grace) and now-s.pressedAt <= buffer then
        s.armed = false
        s.pressedAt = -math.huge
        return true
    end
    return false
end
-- Retract immediately on occlusion. Extend smoothly without passing a new obstacle.
function Motion.boom(previous: number, desired: number, hit: number?, margin: number,
    response: number, dt: number): number
    assert(previous >= 0 and desired >= 0 and margin >= 0 and response >= 0 and dt >= 0)
    local limit = if hit then math.min(desired,math.max(0,hit-margin)) else desired
    return math.min(limit, previous+(limit-previous)*(1-math.exp(-response*dt)))
end
return Motion
