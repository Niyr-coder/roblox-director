-- Transición pura para un perfil normalizado en servidor.
-- Los eventos de resolución proceden de juego validado, nunca del cliente.
local function new()
    return {revision=0, phase="offer", basic=true, assisted=false, passed=false,
        independent=false, reward=false, practice=false, skipped=false}
end
local function step(p, revision, event)
    if revision~=p.revision then return p,"stale" end
    local x=table.clone(p)
    local result="changed"
    if event=="practice" and (p.phase=="offer" or p.phase=="free") then
        x.phase="practice"
        x.practice=true
    elseif event=="skip" and (p.phase=="offer" or p.phase=="practice") then
        x.skipped=true
        x.phase=p.passed and "free" or "task"
        x.assisted=false
    elseif event=="demoDone" and p.phase=="practice" then
        x.phase=p.passed and "free" or "task"
        x.assisted=false
    elseif event=="hint" and p.phase=="task" and not p.assisted then
        x.assisted=true
    elseif event=="success" and p.phase=="task" then
        x.phase="free"
        x.passed=true
        x.independent=p.independent or not p.assisted
        if not p.reward then x.reward=true result="awardCandidate" end
    elseif event=="again" and p.phase=="free" then
        x.phase="task"
        x.assisted=false
    else
        return p,"ignored"
    end
    x.revision+=1
    return x,result
end
return {new=new,step=step}
