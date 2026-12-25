--!strict
-- Servidor. Una receta fija de ejemplo. Entrada en segundos de servidor.
export type Stock = {ore:number, energy:number, plates:number, capacity:number,
    progress:number, cursor:number, recipe:number}
local function uint(x:number,limit:number):boolean
    return type(x)=="number" and x>=0 and x<=limit and x%1==0
end
local function advance(s:Stock, now:number, absent:boolean):(Stock?,string)
    if s.recipe~=1 then return nil,"recipe" end
    if not uint(now,1e11) or not uint(s.cursor,1e11) or now<s.cursor then return nil,"clock" end
    if not uint(s.ore,1e9) or not uint(s.energy,1e9) or not uint(s.capacity,1e9)
        or not uint(s.plates,s.capacity) or not uint(s.progress,4) then return nil,"stock" end
    local elapsed=now-s.cursor
    local paid=if absent then math.min(elapsed,28800) else elapsed
    local limit=math.min(math.floor(s.ore/2),s.energy,s.capacity-s.plates)
    local total=s.progress+paid
    local cycles=math.min(limit,math.floor(total/5))
    local out=table.clone(s)
    out.ore-=cycles*2
    out.energy-=cycles
    out.plates+=cycles
    out.cursor=now
    -- Una parada no acumula deuda. Si ya estaba bloqueada, se congela el avance previo.
    out.progress=if limit==0 then s.progress elseif cycles==limit then 0 else total%5
    return out,if elapsed>paid then "capped" elseif cycles==limit then "blocked" else "running"
end
return table.freeze({advance=advance})
