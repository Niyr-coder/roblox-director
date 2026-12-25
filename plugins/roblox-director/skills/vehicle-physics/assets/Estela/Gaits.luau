--!strict
-- FL/FR delanteras, HL/HR posteriores. Fases ilustrativas de inicio de apoyo.
type Pattern={stance:number,offsets:{[string]:number}}
local patterns:{[string]:Pattern}={
    walk={stance=0.62,offsets={HL=0,FL=0.25,HR=0.5,FR=0.75}},
    trot={stance=0.43,offsets={HL=0,FR=0,HR=0.5,FL=0.5}},
    canterRight={stance=0.32,offsets={HL=0,HR=0.27,FL=0.27,FR=0.54}},
    canterLeft={stance=0.32,offsets={HR=0,HL=0.27,FR=0.27,FL=0.54}},
}
local function advance(phase:number,distance:number,stride:number):number
    assert(phase>=0 and phase<1 and distance>=0 and distance<math.huge and stride>0 and stride<math.huge)
    return (phase+distance/stride)%1
end
local function sample(gait:string,phase:number,leg:string):(boolean,number,number)
    assert(phase>=0 and phase<1)
    local pattern=patterns[gait]
    assert(pattern and pattern.offsets[leg]~=nil)
    local localPhase=(phase-pattern.offsets[leg])%1
    if localPhase<pattern.stance then return true,localPhase/pattern.stance,0 end
    local t=(localPhase-pattern.stance)/(1-pattern.stance)
    return false,t,16*t*t*(1-t)*(1-t)
end
return table.freeze({sample=sample,advance=advance})
