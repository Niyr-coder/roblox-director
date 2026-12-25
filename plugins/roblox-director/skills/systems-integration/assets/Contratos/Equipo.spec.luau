-- ModuleScript opcional de casos preparados. Invocación reservada al usuario.
return function()
    local equipment = require(script.Parent.Equipo)
    local profile = {revision=8, owned={bruma=true, nube=true}, operations={}}
    local command = {id="op-A", copy="bruma", base=8}
    local nextState, status = equipment.propose(profile, command)
    assert(status=="candidate" and nextState and nextState.equipped=="bruma")
    assert(nextState.revision==9 and profile.operations["op-A"]==nil and profile.revision==8)
    local result, duplicate, rev = equipment.propose(nextState, command)
    assert(result==nil and duplicate=="already_applied" and rev==9)
    local _, conflict = equipment.propose(nextState, {id="op-A",copy="nube",base=8})
    assert(conflict=="id_conflict")
    local _, stale = equipment.propose(nextState, {id="op-B",copy="bruma",base=8})
    assert(stale=="stale")
    local _, missing = equipment.propose(nextState, {id="op-B",copy="otra",base=9})
    assert(missing=="unavailable")
end
