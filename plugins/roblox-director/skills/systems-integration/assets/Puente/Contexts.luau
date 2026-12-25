--!strict
-- A token can end only the context that created it, including across respawns.
local Contexts = {}
local rank: {[string]: number} = {aim = 10, menu = 20, film = 30}
export type State = {alive: boolean, serial: number, owners: {[string]: number}}
function Contexts.new(): State
    return {alive = false, serial = 0, owners = {}}
end
function Contexts.life(s: State, alive: boolean)
    table.clear(s.owners)
    s.alive = alive
end
function Contexts.take(s: State, name: string): number?
    if not s.alive or not rank[name] then return nil end
    s.serial += 1
    s.owners[name] = s.serial
    if name ~= "aim" then s.owners.aim = nil end
    return s.serial
end
function Contexts.release(s: State, name: string, token: number): boolean
    if s.owners[name] ~= token then return false end
    s.owners[name] = nil
    return true
end
function Contexts.resolve(s: State): (string, string, boolean)
    if not s.alive then return "dead", "default", false end
    local top, priority = "play", 0
    for name in s.owners do
        if rank[name] > priority then top, priority = name, rank[name] end
    end
    local camera = if top == "film" then "film" elseif top == "aim" then "aim" else "default"
    return top, camera, top == "play" or top == "aim"
end
return Contexts
